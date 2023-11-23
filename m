From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 21:31:01 +0000
Message-ID: <268378.rc1403738068@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1403735362@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1403735362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403738068
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,139 @@
> [...]
> +        description = mdDoc "path to the folders which stores models, custom nodes, input and output files";
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = (
> +          if config.cudaSupport
> +          then pkgs.comfyui

nice catch, I made a typo
