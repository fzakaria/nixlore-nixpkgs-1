From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-update: refactor
Date: Tue, 17 Sep 2024 19:31:17 +0000
Message-ID: <342397.rc1763793863@nixpkgs.nixlore.dev>
In-Reply-To: <342397.rc1763776319@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev> <342397.rc1763776319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397#discussion_r1763793863
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
> @@ -1,42 +1,62 @@
> [...]
> +      (lib.makeBinPath [
> +        nix
> +        nix-prefetch-git
> +        nixpkgs-review
> +      ])
> +    ];
> +
> +    installCheckPhase = ''

It is a bit strange since it calls installed programs. But OK then.
