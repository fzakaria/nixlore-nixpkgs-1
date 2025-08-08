From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Fri, 08 Aug 2025 17:09:47 +0000
Message-ID: <418309.rc2263600688@nixpkgs.nixlore.dev>
In-Reply-To: <418309.rc2255398300@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.rc2255398300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2263600688
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "theOehrly";
> +    repo = "Fast-F1";
> +    rev = "bc032923c5ccb5ccb693fc238a0949d8afaae139";

this was my second time ever packaging something for nixpkgs, using revs and not tags was just an oversight on my part
