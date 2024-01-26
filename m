From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 08:41:23 +0000
Message-ID: <283768.rc1467360898@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3269f911ed30@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3269f911ed30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467360898
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netclient.nix b/nixos/modules/services/networking/netmaker/netclient.nix
> @@ -0,0 +1,75 @@
> [...]
> +      type = with lib.types; bool;
> +      internal = true;
> +      readOnly = true;
> +      default = true;
> +      description = lib.mdDoc ''
> +        Trusts all traffic coming from Netmaker interface.
> +
> +        To disable you can set up rules with

Seems like description is cut off ?
