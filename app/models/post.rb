class Post < ApplicationRecord
  validates :title, :description, presence: true, length: {minimum: 3}

  before_save do
    self.title = self.title + "Wendel"
  end
end
