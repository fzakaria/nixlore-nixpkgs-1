From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4; python312Packages.primp: 0.6.4 -> 0.6.5
Date: Tue, 12 Nov 2024 11:22:17 +0000
Message-ID: <355393.rc1837933167@nixpkgs.nixlore.dev>
In-Reply-To: <355393.patch.06d09b00d91e@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev> <355393.patch.06d09b00d91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393#discussion_r1837933167
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -13,24 +13,23 @@
> [...]
> -    owner = "deedy5";
> -    repo = "duckduckgo_search";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-5AuPAv78ePrnCr5L4CfIu/fq7Ha19zC78zg8JLu3U2A=";
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "duckduckgo_search";
> +    hash = "sha256-cTF9De45PLLA+40u7cdrug2Mk8dS/pe+ADDDm4n9Bfk=";

Why this?
