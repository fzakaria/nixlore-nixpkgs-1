From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:52:59 +0000
Message-ID: <335631.rc1735330784@nixpkgs.nixlore.dev>
In-Reply-To: <335631.r2267279301@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.r2267279301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735330784
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
> @@ -38,22 +35,22 @@ let
>      };
>    };
>  
> -  # Allow overriding leaves of the default config despite types.attrs not doing any merging.
> -  jvbConfig = recursiveUpdate defaultJvbConfig cfg.config;
> +  # Allow overriding leaves of the default config despite lib.types.attrs not doing any merging.

revert
