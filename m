From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Mon, 27 May 2024 05:51:27 +0000
Message-ID: <268378.rc1615504796@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1615349063@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1615349063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1615504796
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,498 @@
> [...]
> +      multi-user = mkOption {
> +        type = types.bool;
> +        default = false;
> +      };
> +
> +      cuda-device = mkOption {
> +        type = types.nullOr types.str;
> +        description = ''The CUDA device to use.  Query for this using lspci or lshw.  Leave as null to auto-detect and/or use Nix CUDA settings (verify this before merging!).'';

Just verified it's not needed and ComfyUI will detect the device.  Thanks!
