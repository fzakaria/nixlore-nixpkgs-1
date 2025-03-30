From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlenavmap: init 3.0.16
Date: Sun, 30 Mar 2025 05:18:17 +0000
Message-ID: <394303.rc2020067743@nixpkgs.nixlore.dev>
In-Reply-To: <394303.patch.c0d7db4865c4@nixpkgs.nixlore.dev>
References: <394303@nixpkgs.nixlore.dev> <394303.patch.c0d7db4865c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394303#discussion_r2020067743
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/atools.nix b/pkgs/by-name/li/littlenavmap/atools.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rmdir $out
> +    mv D/atools $out
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = {
> +    description = "Atools is a static library extending Qt for exception handling, a log4j like logging framework, Flight Simulator related utilities like BGL reader and more";

should be adjusted to match [description guidelines](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
