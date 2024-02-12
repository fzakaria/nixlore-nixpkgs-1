From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knossosnet: init at 1.0.0
Date: Mon, 12 Feb 2024 20:55:36 +0000
Message-ID: <281174.rc1486761255@nixpkgs.nixlore.dev>
In-Reply-To: <281174.patch.b8d8ec39dd0a@nixpkgs.nixlore.dev>
References: <281174@nixpkgs.nixlore.dev> <281174.patch.b8d8ec39dd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281174#discussion_r1486761255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  runtimeDeps = [ fontconfig openal xorg.libX11 xorg.libICE xorg.libSM ];
> +  src = fetchFromGitHub {
> +    owner = "KnossosNET";
> +    repo = "Knossos.NET";
> +    rev = "v${version}";
> +    hash = "sha256-nMxi6OPoyXrrjPa60DM7ZSCQ/zOuwWNuDm0rb7oO3Yc=";
> +  };
> +  meta = with lib; {

meta.maintainers must be set
