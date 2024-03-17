From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Sun, 17 Mar 2024 14:23:41 +0000
Message-ID: <296199.rc1527523694@nixpkgs.nixlore.dev>
In-Reply-To: <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1527523694
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  callPackage,
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  nixos,
> +  testers,
> +  hello,
> +  fetchgit,

Please remove the unused attributes
