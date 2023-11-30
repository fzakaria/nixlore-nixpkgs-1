From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 30 Nov 2023 13:53:36 +0000
Message-ID: <268378.rc1410706494@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1410706494
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,139 @@
> [...]
> +        default = false;
> +        description = mdDoc ''
> +          Uses the CPU for everything. Very slow, but needed if there is no hardware acceleration.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

`types.port`
