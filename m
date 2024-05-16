From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix cross: appstream, wlroots, wlogout
Date: Thu, 16 May 2024 11:44:51 +0000
Message-ID: <305241.rc1603192882@nixpkgs.nixlore.dev>
In-Reply-To: <305241.rc1572171094@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev> <305241.rc1572171094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241#discussion_r1603192882
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -127,9 +127,11 @@ rec {
>    wlroots_0_17 = generic {
>      version = "0.17.2";
>      hash = "sha256-Of9qykyVnBURc5A2pvCMm7sLbnuuG7OPWLxodQLN2Xg=";
> +    extraNativeBuildInputs = [
> +      hwdata

There are some related discussions: https://lists.openembedded.org/g/openembedded-devel/topic/94909525
