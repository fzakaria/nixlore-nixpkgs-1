From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fadein: init at 5.0.13
Date: Sat, 14 Jun 2025 02:17:54 +0000
Message-ID: <416572.rc2146378265@nixpkgs.nixlore.dev>
In-Reply-To: <416572.patch.465d3cd394f4@nixpkgs.nixlore.dev>
References: <416572@nixpkgs.nixlore.dev> <416572.patch.465d3cd394f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416572#discussion_r2146378265
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fadein/package.nix b/pkgs/by-name/fa/fadein/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pango,
> +  xorg,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "fadein";
> +  version = "4.2.0-unstable-2025-04-08";

I had marked it this way since I hadn't figured out how to get a versioned url, wasn't sure if that qualified? Should I use archive.org? I was under the impression that was bad practice.
