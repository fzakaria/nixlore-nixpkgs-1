From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: fix `gcc-14` build
Date: Mon, 13 Jan 2025 14:26:11 +0000
Message-ID: <373304.rc1913276096@nixpkgs.nixlore.dev>
In-Reply-To: <373304.patch.fec76ff78817@nixpkgs.nixlore.dev>
References: <373304@nixpkgs.nixlore.dev> <373304.patch.fec76ff78817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373304#discussion_r1913276096
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spaceFM/package.nix b/pkgs/by-name/sp/spaceFM/package.nix
> @@ -35,6 +36,14 @@ stdenv.mkDerivation rec {
>  
>      # restrict GDK backends to only X11
>      ./x11-only.patch
> +
> +    # gcc-14 build fix from:
> +    #   https://github.com/IgnorantGuru/spacefm/pull/816

This is an open PR from April. I'm ok depending on it.
