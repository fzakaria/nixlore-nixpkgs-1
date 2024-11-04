From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme-transparent: init at 0-unstable-2024-03-22
Date: Mon, 04 Nov 2024 07:33:00 +0000
Message-ID: <343373.rc1827286393@nixpkgs.nixlore.dev>
In-Reply-To: <343373.rc1826861828@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev> <343373.rc1826861828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373#discussion_r1827286393
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +materia-theme.overrideAttrs (oldAttrs: rec {
> +  pname = "materia-theme-transparent";
> +  version = "20210322";
> +
> +  src = fetchFromGitHub {
> +    owner = "ckissane";
> +    repo = pname;
> +    rev = "c5d95bb";

It is just the full commit hash. The shortened hash may eventually be ambiguous.
