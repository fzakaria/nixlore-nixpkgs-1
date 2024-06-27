From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] easyeffects: 7.1.6 -> 7.1.7; adopt; refactor
Date: Thu, 27 Jun 2024 19:19:45 +0000
Message-ID: <322534.rc1657697998@nixpkgs.nixlore.dev>
In-Reply-To: <322534.rc1657477890@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev> <322534.rc1657477890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534#discussion_r1657697998
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
> @@ -1,11 +1,11 @@
>  {
>    lib,
>    stdenv,
> -  appstream-glib,
> -  desktop-file-utils,
> -  deepfilternet,
>    fetchFromGitHub,
> +  appstream-glib,

> There's no established rule to change the order of input arguments

im aware, it's just my preference

> also appstream-glib can be removed as it's deprecated.

upstream still uses it to validate the appstream information though?
