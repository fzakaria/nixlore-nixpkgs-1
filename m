From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.1 -> 15.0.2
Date: Fri, 04 Apr 2025 00:10:45 +0000
Message-ID: <395857.rc2027906124@nixpkgs.nixlore.dev>
In-Reply-To: <395857.patch.c9ee6837d403@nixpkgs.nixlore.dev>
References: <395857@nixpkgs.nixlore.dev> <395857.patch.c9ee6837d403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395857#discussion_r2027906124
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -13,13 +13,13 @@
> [...]
>      if stdenv.hostPlatform.isLinux then
>        fetchzip {
>          url = "https://download.sweetscape.com/010EditorLinux64Installer${finalAttrs.version}.tar.gz";
> -        hash = "sha256-/Bfm/fPX3Szla23U9+qoq99E2v8jC3f9pgkJMTxNFUk=";
> +        hash = "sha256-oXwC4criDox8rac7mnJroqxMNKU7k+y7JQqc88XoRFc=";
>        }
>      else
>        fetchurl {

The hash for darwin needs to be updated as well
