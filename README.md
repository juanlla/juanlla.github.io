# Juan Llavador Peralt — academic website

Source for [juanlla.github.io](https://juanlla.github.io), built with Jekyll and the Academic Pages template.

## Content

- `_pages/about.md` contains the homepage biography, research, and teaching sections.
- `_data/navigation.yml` controls the top navigation.
- `_config.yml` contains site-wide metadata and author information.
- `files/` contains the CV, papers, slides, and teaching material.
- `images/` contains the profile image, logo, and site icons.

Template collections such as publications, talks, posts, and portfolio entries remain unpublished until their front matter explicitly sets `published: true`.

## Local preview

Install a current Ruby version with Homebrew and use Bundler to keep dependencies isolated from the system Ruby:

```bash
brew install ruby
bundle config set --local path vendor/bundle
bundle install
bundle exec jekyll serve --livereload
```

Then open <http://127.0.0.1:4000>.

The generated `_site/`, dependency directories, and local Bundler configuration are ignored by Git.

## Docker preview

If Docker is available:

```bash
docker-compose up --build
```

Then open <http://127.0.0.1:4000>. Stop the preview with `Ctrl+C`.

## Before publishing

Run a local build and review the changed files:

```bash
bundle exec jekyll build
git status
git diff --check
```

Do not commit credentials, private data, dependency directories, or generated `_site/` files.
