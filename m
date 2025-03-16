From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Sun, 16 Mar 2025 17:58:43 +0000
Message-ID: <380249.rc1997673015@nixpkgs.nixlore.dev>
In-Reply-To: <380249.rc1997657073@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev> <380249.rc1997657073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#discussion_r1997673015
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -0,0 +1,180 @@
> +{
> +  lib,
> +  stdenv,

Yep, that works fine, thanks for noticing!
