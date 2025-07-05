From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 05 Jul 2025 15:42:06 +0000
Message-ID: <416148.rc2187385365@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2187379083@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2187379083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2187385365
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,590 @@
> [...]
> +      };
> +    };
> +    # order is as follows
> +    # "pangolin.service"
> +    # "gerbil.service"
> +    # "traefik.service"
> +    ### TODO:
> +    # make tunnels declarative by calling API

Not for this PR, will come when the upstream API is stable. Still too new to really depend on that :)
