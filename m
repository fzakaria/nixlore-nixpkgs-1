From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-packages-updater runs into rate limits
Date: Wed, 09 Oct 2024 21:56:18 +0000
Message-ID: <347478.c2403500051@nixpkgs.nixlore.dev>
In-Reply-To: <347478@nixpkgs.nixlore.dev>
References: <347478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347478#issuecomment-2403500051
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a warning that pops up when you launch the updater without github-token
```
$ luarocks-packages-updater --help
....
  --github-token GITHUB_TOKEN, -t GITHUB_TOKEN
                        Allows to set --proc to higher values. Uses GITHUB_API_TOKEN environment variables as the default value.
```
`--debug=DEBUG` also shows more of the failures
Any improvement welcome. Out of curiosity what package are you trying to add ?
