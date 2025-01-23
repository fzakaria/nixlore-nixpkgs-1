From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Thu, 23 Jan 2025 20:16:32 +0000
Message-ID: <376162.c2610931720@nixpkgs.nixlore.dev>
In-Reply-To: <376162@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#issuecomment-2610931720
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the correct package this time 😁
```
Usage: stract <COMMAND>

Commands:
  indexer               Build an index
  centrality            Calculate centrality metrics that estimates a websites importance. These metrics are used to rank search results
  webgraph              Webgraph specific commands
  search-server         Deploy the search server
  entity-search-server  Deploy the entity search server
  api                   Deploy the json http api. The api interacts with the search servers, webgraph servers etc. to provide the necesarry functionality
  crawler               Deploy the crawler
  safety-classifier     Train or run inference on the classifier that predicts if a webpage is NSFW or SFW
  configure             Setup dev environment
  live-index            Commands for the live index
  web-spell             Build spell correction model
  site-stats            Compute statistics for sites
  ampc                  Commands to compute distributed graph algorithms
  admin                 Commands for the admin interface to manage stract
  help                  Print this message or the help of the given subcommand(s)

Options:
  -h, --help     Print help
  -V, --version  Print version
```
