From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrescat: init at 1.0
Date: Mon, 10 Mar 2025 10:35:41 +0000
Message-ID: <388647.rc1987023632@nixpkgs.nixlore.dev>
In-Reply-To: <388647.patch.793f9b4cd011@nixpkgs.nixlore.dev>
References: <388647@nixpkgs.nixlore.dev> <388647.patch.793f9b4cd011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388647#discussion_r1987023632
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrescat/package.nix b/pkgs/by-name/xr/xrescat/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  gnumake,
> +  gcc,
> +  gdb,
> +  xorg,
> +  SDL2,
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` is generally a pattern to avoid:
- #315337
