From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 08 Sep 2024 00:21:09 +0000
Message-ID: <323231.rc1749013123@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1742681110@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1742681110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1749013123
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,504 @@
> [...]
> +        description = ''
> +          secret used to sign JWT tokens. 64 bytes long string.
> +
> +          ::: {.warning}
> +            This secret is stored in the WORLD-READABLE Nix store
> +          ::
> +        '';
> +      };

Done. Also added a passwordFile option.
