From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 22:14:01 +0000
Message-ID: <386878.rc1986433259@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986317359@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986317359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986433259
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +        '';
> +      };
> +
> +      devRootTokenID = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = ''
> +          Initial root token. This only applies when {option}`services.openbao.dev` is true

Done.
