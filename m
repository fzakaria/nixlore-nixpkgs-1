From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Sun, 13 Jul 2025 09:06:20 +0000
Message-ID: <418452.rc2203246987@nixpkgs.nixlore.dev>
In-Reply-To: <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2203246987
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,157 @@
> [...]
> +        description = ''
> +          Enables whitelist mode.
> +        '';
> +      };
> +
> +      extensionDir = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;

extensionDir could be put in the state directory with data directory. Sillytavern will take over it.
