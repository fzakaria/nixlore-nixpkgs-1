From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Fri, 10 May 2024 04:17:27 +0000
Message-ID: <306516.rc1596230139@nixpkgs.nixlore.dev>
In-Reply-To: <306516.rc1596044478@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.rc1596044478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596230139
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/blenderfarm.nix b/nixos/modules/services/misc/blenderfarm.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    group = lib.mkOption {
> +      description = "Group under which blenderfarm runs.";
> +      default = "blenderfarm";
> +      type = str;
> +    };
> +
> +    BasicSecurityPasswordFile = lib.mkOption {

Isn't this camelCase'd?
