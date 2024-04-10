From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Wed, 10 Apr 2024 15:17:45 +0000
Message-ID: <303085.rc1559644546@nixpkgs.nixlore.dev>
In-Reply-To: <303085.rc1559490358@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.rc1559490358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1559644546
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hiddify-next/default.nix b/pkgs/applications/networking/hiddify-next/default.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, stdenv
> +, appimageTools
> +, fetchurl
> +}: let
> +  pname = "hiddify";

Sure! that's more reasonable.
