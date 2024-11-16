From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Sat, 16 Nov 2024 22:12:46 +0000
Message-ID: <322957.rc1845249814@nixpkgs.nixlore.dev>
In-Reply-To: <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1845249814
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  xorg,
> +  zlib,
> +}:
> +
> +clangStdenv.mkDerivation rec {
> +  pname = "friction.graphics";
> +  version = "0.9.6.1";
> +  src = fetchgit {

Please use fetchFromGitHub, with tag = "v${version}"
