From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.duckduckgo-search: 6.3.2 -> 6.3.4; python312Packages.primp: 0.6.4 -> 0.6.5
Date: Tue, 12 Nov 2024 13:23:46 +0000
Message-ID: <355393.rc1838095012@nixpkgs.nixlore.dev>
In-Reply-To: <355393.rc1837933167@nixpkgs.nixlore.dev>
References: <355393@nixpkgs.nixlore.dev> <355393.rc1837933167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355393#discussion_r1838095012
X-GitHub-Login: drawbu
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

Because we can't run the tests anyway because they need internet access, so I figured out it could be better, but I am maybe wrong. Is fetchFromGithub preferred for fetching the sources?
