From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Mon, 22 Apr 2024 11:41:58 +0000
Message-ID: <305019.rc1574614162@nixpkgs.nixlore.dev>
In-Reply-To: <305019.rc1574612951@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.rc1574612951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1574614162
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "grist-core";
> +      description = "Group under which grist-core runs.";
> +    };
> +
> +    pythonEnv = mkOption {

Plus, as `visible = false` the example will not show up anywhere, so maybe remove it ?
