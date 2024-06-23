From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sun, 23 Jun 2024 21:44:40 +0000
Message-ID: <321601.rc1650191214@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.d147bd7923df@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.d147bd7923df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1650191214
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, python312

this should be set in all-packages.nix

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults
