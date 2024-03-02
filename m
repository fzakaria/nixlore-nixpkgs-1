From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sat, 02 Mar 2024 07:42:12 +0000
Message-ID: <291346.rc1509905945@nixpkgs.nixlore.dev>
In-Reply-To: <291346.rc1509721950@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.rc1509721950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1509905945
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  deno,
> +}:

thanks, I used `nixfmt-rfc-style` too soon
