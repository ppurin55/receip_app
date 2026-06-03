class Recipe < ApplicationRecord
    def self.search(query)
        if query.present?
            where("Title LIKE ? OR ingredients LIKE ?","%#{query}%","%#{query}%")
        else
            all
        end
    end
end
