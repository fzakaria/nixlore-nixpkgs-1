From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kmscon: add package option
Date: Tue, 09 Sep 2025 13:42:36 +0000
Message-ID: <400296.rc2333680510@nixpkgs.nixlore.dev>
In-Reply-To: <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
References: <400296@nixpkgs.nixlore.dev> <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400296#discussion_r2333680510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -27,23 +28,17 @@ in
> [...]
> -          including full unicode support, and when the video card supports drm
> -          should be much faster.
> -        '';
> -        type = types.bool;
> -        default = false;
> -      };
> +      enable = mkEnableOption ''
> +        kmscon as the virtual console instead of gettys.

The dot should also not be here.
