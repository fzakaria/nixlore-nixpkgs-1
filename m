From: "LinuxWhatA" <LinuxWhatA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xunlei-uos: init at 1.0.0.5
Date: Fri, 10 Jan 2025 04:21:03 +0000
Message-ID: <372432.rc1909802368@nixpkgs.nixlore.dev>
In-Reply-To: <372432.rc1909793691@nixpkgs.nixlore.dev>
References: <372432@nixpkgs.nixlore.dev> <372432.rc1909793691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372432#discussion_r1909802368
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xunlei/package.nix b/pkgs/by-name/xu/xunlei/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  libXScrnSaver,
> +}:
> +
> +let
> +  sources = import ./sources.nix;
> +
> +  xunlei = stdenv.mkDerivation rec {
> +    pname = "xunlei";

Okay, then I'll change it to `xunlei-uos`
