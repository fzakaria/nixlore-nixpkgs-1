From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme-transparent: init at 0-unstable-2024-03-22
Date: Mon, 04 Nov 2024 17:37:04 +0000
Message-ID: <343373.rc1828124768@nixpkgs.nixlore.dev>
In-Reply-To: <343373.rc1827130728@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev> <343373.rc1827130728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373#discussion_r1828124768
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +}:
> +materia-theme.overrideAttrs (oldAttrs: rec {
> +  pname = "materia-theme-transparent";
> +  version = "0-unstable-2021-03-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "ckissane";
> +    repo = pname;

What is the point of hardcoding the repo? Is it to better help overrides? They would be overriding the src manually anyway. Thanks for the suggestions :)
