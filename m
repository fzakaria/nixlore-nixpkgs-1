From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Mon, 27 May 2024 05:51:44 +0000
Message-ID: <268378.rc1615504949@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1615354698@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1615354698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1615504949
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix
> @@ -0,0 +1,498 @@
> [...]
> +      #                 [--disable-smart-memory] [--deterministic]
> +      #                 [--dont-print-server] [--quick-test-for-ci]
> +      #                 [--windows-standalone-build] [--disable-metadata]
> +      #                 [--multi-user] [--verbose]
> +      extraArgs = mkOption {
> +        type = types.attrsOf types.str;
> +        default = {};
> +        example = "--preview-method auto";

Good catch.  Corrected!
