# frozen_string_literal: true

# Crawler entry point. relaton/support's shared crawler.yml runs
# `bundle exec ruby crawler.rb`, then zips every changed index*.yaml and
# commits data/ with the yaml and zip. Nothing is zipped here.
#
# Walks NISO's Crossref deposits (prefix 10.3789, type standard; the ~86
# publications fit in one request, paced at one a second, no credentials) and
# writes data/*.yaml and index-v2.yaml.

require "fileutils"
require "relaton/niso/data_fetcher"

# Narrower than `index*`, which would also match a Ruby source named index*.rb
# next to this file -- relaton-data-bipm hit that bug. spec/crawler_spec.rb
# guards it.
FileUtils.rm Dir.glob("index-v*.{yaml,zip}")

# data/ is kept, not removed: `prune: true` deletes the files this run did not
# write (withdrawn publications), but only when the run wrote at least 90% of
# the existing corpus. A crawl that stops early therefore leaves data/ as it
# was, where an `rm -rf data` would commit and publish a mass deletion.
Relaton::Niso::DataFetcher.fetch "niso-crossref", prune: true
