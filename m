From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme-transparent: init at 0-unstable-2024-03-22
Date: Sun, 03 Nov 2024 22:41:07 +0000
Message-ID: <343373.rc1827082984@nixpkgs.nixlore.dev>
In-Reply-To: <343373.rc1826861798@nixpkgs.nixlore.dev>
References: <343373@nixpkgs.nixlore.dev> <343373.rc1826861798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343373#discussion_r1827082984
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme-transparent/default.nix b/pkgs/data/themes/materia-theme-transparent/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  materia-theme,
> +}:
> +materia-theme.overrideAttrs (oldAttrs: rec {
> +  pname = "materia-theme-transparent";
> +  version = "20210322";

Just wondering, what does the prefix exactly mean? I get changing the date (that was just copied from the upstream nixpkgs materia-theme). Thanks for the suggestions.
