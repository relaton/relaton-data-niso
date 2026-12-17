# relaton-data-niso

Data repo for `Relaton::Niso`. See README.adoc.

- `crawler.rb` deletes `index-v*.{yaml,zip}` (never `data/`), then calls
  `Relaton::Niso::DataFetcher.fetch "niso-crossref", prune: true` (Crossref
  prefix 10.3789, type standard, 86 documents). Prune mode removes stale files
  only after a >= 90% crawl. It writes `index-v2.yaml` only; the shared
  crawler.yml in relaton/support zips and commits.
- `check_data.rb [GLOB]` round-trips YAML through `Relaton::Niso::Item`. Read
  files with `encoding: "UTF-8"`, or the string compare fails on non-ASCII.
- `.github/workflows/*.yml` are byte copies of relaton/support Cimas templates;
  `spec/workflows_spec.rb` pins that (skips when `../support` is absent).
- The index mixes `Pubid::Niso` (RP/TR) and `Pubid::Ansi` (joint ANSI/NISO)
  rows; the consumer builds its index with `pubid_class: ::Pubid::Identifier`.
- Test: `bundle exec rake` (rspec). The specs never contact Crossref.
