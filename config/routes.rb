Rails.application.routes.draw do
  devise_for :users
  get "up" => "rails/health#show", as: :rails_health_check
  get '/new', to: 'posts#new', as: :new_post
  post '/create', to: 'posts#create', as: :create_post
  get '/:id', to: 'posts#show', as: :post
  get '/', to: 'posts#index', as: :posts
  delete '/:id', to: 'posts#destroy', as: :post_delete
  get '/:id/edit', to: 'posts#edit', as: :edit_post
  patch '/:id', to: 'posts#update', as: :update_post
end
