From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 22 Jun 2025 07:29:17 +0000
Message-ID: <416148.rc2160249782@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2160131245@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2160131245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2160249782
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,567 @@
> [...]
> +      groups.fossorial = {
> +        members = [
> +          "pangolin"
> +          "gerbil"
> +          "traefik"
> +        ];
> +      };
> +    };

`DynamicUser` should be possible for Newt, but it may be more complicated with the server stack.
