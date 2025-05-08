From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 08 May 2025 01:03:25 +0000
Message-ID: <405028.rc2078729522@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2078729522
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,136 @@
>  {
>    lib,
> -  appimageTools,
> -  fetchurl,
> -  nix-update-script,

I think this line needs to be kept.
