# frozen_string_literal: true

module InstanceSettings
  class AdminInput
    attr_reader :values, :errors

    def initialize(values)
      geocoding = GeocodingInput.new(values)
      map_matching = MapMatchingInput.new(geocoding.values)

      backup = BackupInput.new(map_matching.values)

      @values = backup.values
      @errors = geocoding.errors + map_matching.errors + backup.errors
    end

    def valid?
      errors.empty?
    end
  end
end
