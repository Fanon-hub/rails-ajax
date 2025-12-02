class FavoritesController < ApplicationController
  before_action :set_blog

  def create
    @favorite = @blog.favorites.create(user: current_user)
    respond_to do |format|
      format.html { redirect_to blogs_path }
      format.js
    end
  end

  def destroy
    @favorite = @blog.favorites.find_by(user: current_user)
    @favorite.destroy if @favorite
    respond_to do |format|
      format.html { redirect_to blogs_path }
      format.js
    end
  end

  private

  def set_blog
    @blog = Blog.find(params[:blog_id])
  end
end