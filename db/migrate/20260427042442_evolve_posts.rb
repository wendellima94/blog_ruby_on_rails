class EvolvePosts < ActiveRecord::Migration[8.1]
  def change
    rename_column :posts, :description, :body

    change_column :posts, :body, :text

    add_column :posts, :slug, :string
    add_column :posts, :published, :boolean, default: false, null: false
    add_column :posts, :published_at, :datetime
    add_column :posts, :views_count, :integer, default: 0, null: false
    
    add_index :posts, :slug, unique: true
  end
end
