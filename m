From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: fix qt6.9 build
Date: Tue, 03 Jun 2025 20:44:41 +0000
Message-ID: <413392.rc2124893801@nixpkgs.nixlore.dev>
In-Reply-To: <413392.patch.faa82381b6ae@nixpkgs.nixlore.dev>
References: <413392@nixpkgs.nixlore.dev> <413392.patch.faa82381b6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413392#discussion_r2124893801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -57,6 +58,13 @@ stdenv.mkDerivation rec {
>        qt5compat
>      ];
>  
> +  patches = [
> +    (fetchpatch {

Add a comment linking to the PR/issue.
