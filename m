From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anakron: init at 0.3.1
Date: Sat, 15 Mar 2025 19:55:48 +0000
Message-ID: <389852.rc1997270525@nixpkgs.nixlore.dev>
In-Reply-To: <389852.rc1997240732@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev> <389852.rc1997240732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852#discussion_r1997270525
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "anakron";
> +  version = "0.3.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${version}/ANAKRON-release_v${version}.zip";

Makes sense. Thanks for explaining it to me!
