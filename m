From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 23:59:53 +0000
Message-ID: <347797.rc1883051044@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1882919893@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1882919893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1883051044
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,525 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  inherit (lib)

I get where you're coming from, I'm just speaking from my experience which may be different. Ultimately I think it's your choice, but if you're interested to see what the difference is feel free to check out https://github.com/NixOS/nixpkgs/blob/master/nixos%2Fmodules%2Fservices%2Fsecurity%2Fkanidm.nix. It's a much more extreme example, but I think it's better for it.
