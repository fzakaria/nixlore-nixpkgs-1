From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: hotfix to current commit
Date: Mon, 10 Mar 2025 10:39:31 +0000
Message-ID: <387114.rc1987029651@nixpkgs.nixlore.dev>
In-Reply-To: <387114.patch.6d03560e7db5@nixpkgs.nixlore.dev>
References: <387114@nixpkgs.nixlore.dev> <387114.patch.6d03560e7db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387114#discussion_r1987029651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
> @@ -22,15 +22,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-shell-extension-gsconnect";
> -  version = "58";
> +  version = "4889447";

You cannot just use commit id here. The `rev` prefixes the `version` with `v`.

Also, as per the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning), you should use `58-unstable-2025-02-28` as the version for commit snapshots.
