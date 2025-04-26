From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: add installCheckPhase
Date: Sat, 26 Apr 2025 16:50:14 +0000
Message-ID: <402056.rc2061488739@nixpkgs.nixlore.dev>
In-Reply-To: <402056.rc2061483302@nixpkgs.nixlore.dev>
References: <402056@nixpkgs.nixlore.dev> <402056.rc2061483302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402056#discussion_r2061488739
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -2,6 +2,7 @@
>    lib,
>    fetchurl,
>    stdenv,
> +  dprint,

Ah, understood. Creating writable $HOME makes it possible to write $HOME/.cache :heavy_check_mark:
