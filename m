From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 16:08:18 +0000
Message-ID: <352300.rc1822949108@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1822822684@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1822822684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1822949108
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,109 @@
> [...]
> +        Generally, each scheduler has its own set of options. and they are
> +        incompatible with each other.
> +        :::
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

Yes, that.
