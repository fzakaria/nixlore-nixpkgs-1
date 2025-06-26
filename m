From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Thu, 26 Jun 2025 10:07:03 +0000
Message-ID: <419870.c3007939778@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3007939778
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My run of `nixpkgs-review pr --print-result 419870` returns `Nothing to be built.`

Because it fetches the results from GH action cache

```
➜  nixpkgs git:(master) nix-shell -p nixpkgs-review --run "nixpkgs-review pr --print-result 419870"
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
```
