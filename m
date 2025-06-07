From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 06:00:46 +0000
Message-ID: <404045.rc2133436724@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.133b3319e54d@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.133b3319e54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133436724
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/reviewer-refocus-card/default.nix b/pkgs/games/anki/addons/reviewer-refocus-card/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "glutanimate";
> +    repo = "anki-addons-misc";
> +    rev = "7b981836e0a6637a1853f3e8d73d022ab95fed31";
> +    sparseCheckout = [ "src/reviewer_refocus_card" ];
> +    hash = "sha256-181hyc4ED+0lBzn1FnrBvNIYIUQF8xEDB3uHK6SkpHw=";
> +  };
> +  sourceRoot = "source/src/reviewer_refocus_card";

Same here
