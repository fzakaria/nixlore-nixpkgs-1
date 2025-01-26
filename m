From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 26 Jan 2025 22:02:37 +0000
Message-ID: <294622.rc1929881428@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1929881428
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    "XLC=${stdenv.xlc.targetPrefix}xlc"
> +    "NROFF=${stdenv.nroff.targetPrefix}nroff"
> +    "CD=${stdenv.cd.targetPrefix}cd"
> +    "MAKE=${stdenv.make.targetPrefix}make"
> +    "RM=${stdenv.rm.targetPrefix}rm"
> +    "AR=${stdenv.ar.targetPrefix}ar"
> +    "RANLIB=${stdenv.ranlib.targetPrefix}ranlib"
> +    "TOUCH=${stdenv.touch.targetPrefix}touch"

And touch too, I think.
