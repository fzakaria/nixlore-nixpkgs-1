From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sun, 16 Jun 2024 02:22:01 +0000
Message-ID: <320146.rc1641596010@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1641595725@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1641595725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1641596010
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.libgcc or null # libgcc_s.so

My mistake, I honestly missed it
