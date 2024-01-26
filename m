From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 08:56:04 +0000
Message-ID: <283768.rc1467375281@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467375281
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,625 @@
> [...]
> +          acl =
> +            if !cfg.mqtt.acl.restricted then [
> +              "readwrite #"
> +            ] else [
> +              # search for `client.Subscribe` in:
> +              # - https://github.com/gravitl/netmaker
> +              # - https://github.com/gravitl/netclient
> +              # https://github.com/gravitl/netclient

Why are these commented out ?
