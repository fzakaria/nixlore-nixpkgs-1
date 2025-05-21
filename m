From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ddddocr: init at 1.5.6
Date: Wed, 21 May 2025 22:54:06 +0000
Message-ID: <409264.rc2101318227@nixpkgs.nixlore.dev>
In-Reply-To: <409264.rc2100120124@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev> <409264.rc2100120124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101318227
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "ddddocr";
> +  version = "1.5.6";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-KDmpQL+r4C4yhO8/nSoDcpKqn2QfNVtDqbcL7Onhtz0=";
> +  };

They don't version their github (no releases, no tags, no branches), it would be manually moving commit hashes every release (and I expect the bot wouldn't be able to help).  By using pypi we can move between actual meaningful version numbers.
