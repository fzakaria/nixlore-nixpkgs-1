From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Wed, 16 Jul 2025 12:16:22 +0000
Message-ID: <423744.rc2210207968@nixpkgs.nixlore.dev>
In-Reply-To: <423744.rc2210046651@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.rc2210046651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2210207968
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

How would you perform the decoupling? Fetch it twice?
