From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Mon, 27 May 2024 05:52:27 +0000
Message-ID: <268378.rc1615505441@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1615354601@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1615354601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1615505441
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,498 @@
> [...]
> +        type = types.nullOr types.enum;
> +        # TODO: Learn what cross-attention is, and describe it here.
> +        description = '' '';
> +        default = null;
> +      };
> +
> +      preview-method = mkOption {
> +        type = types.nullOr types.oneOf [

... wow this is what fixed it for me!  Thank you!!!  Once I had this sorted, it was just adding some `description` fields as needed.
