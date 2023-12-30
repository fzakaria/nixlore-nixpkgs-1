From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: 5.4 -> 5.5
Date: Sat, 30 Dec 2023 09:48:56 +0000
Message-ID: <275378.rc1438535344@nixpkgs.nixlore.dev>
In-Reply-To: <275378.patch.ca5dd20ddec0@nixpkgs.nixlore.dev>
References: <275378@nixpkgs.nixlore.dev> <275378.patch.ca5dd20ddec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275378#discussion_r1438535344
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -28,13 +28,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gnucash";
> -  version = "5.4";
> +  version = "5.5";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      # Upstream uploaded a -1 tarball on the same release, remove on next release

Remove this note about -1 tarball name
