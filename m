From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Thu, 19 Jun 2025 12:50:09 +0000
Message-ID: <418135.rc2156953727@nixpkgs.nixlore.dev>
In-Reply-To: <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev> <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135#discussion_r2156953727
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -23,12 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    src =
> -    let
> -      # from the URL the download page where you click the "only download" button is at
> -      REFERID = "5baba0af3eda41ee9cd0ec7349660d74";
> -      # from the URL that the POST happens to, see browser console
> -      DOWNLOADID = "bc31044728f146859c6d9e0ccef868d8";
> -    in
>      runCommandLocal "${finalAttrs.pname}-${lib.versions.majorMinor finalAttrs.version}-src.tar.gz"

..which you already successfully use here
