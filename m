From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Wed, 16 Jul 2025 12:17:28 +0000
Message-ID: <423744.rc2210211077@nixpkgs.nixlore.dev>
In-Reply-To: <423744.rc2210046651@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.rc2210046651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2210211077
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/default.nix b/pkgs/os-specific/linux/sheep-net/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  stdenv,
> +  basiliskii,
> +  lib,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "sheep_net";
> +  version = basiliskii.version;
> +  src = basiliskii.src;

it's not that updates could break things, it's that updates can fix things. E.g https://github.com/kanjitalk755/macemu/pull/280
