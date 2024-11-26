From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] virtualisation: Use system.build.image, normalize file names
Date: Tue, 26 Nov 2024 18:04:00 +0000
Message-ID: <359339.rc1859024186@nixpkgs.nixlore.dev>
In-Reply-To: <359339.rc1858978769@nixpkgs.nixlore.dev>
References: <359339@nixpkgs.nixlore.dev> <359339.rc1858978769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359339#discussion_r1859024186
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
> @@ -0,0 +1,70 @@
> [...]
> +  extendModules,
> +  ...
> +}:
> +let
> +  inherit (lib) types;
> +
> +  imageModules = {
> +    azure = [ ../virtualisation/azure-image.nix ];

Its in https://github.com/NixOS/nixpkgs/pull/359345. While splitting the PR, i decided to do the modules in 2 PRs. One PR per module seemed overkill with ~20 modules.
