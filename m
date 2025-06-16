From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrpt-reporter: init at 0.5.0
Date: Mon, 16 Jun 2025 16:35:03 +0000
Message-ID: <415483.rc2150421986@nixpkgs.nixlore.dev>
In-Reply-To: <415483.rc2150395252@nixpkgs.nixlore.dev>
References: <415483@nixpkgs.nixlore.dev> <415483.rc2150395252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415483#discussion_r2150421986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
> @@ -0,0 +1,324 @@
> [...]
> +              default = "/var/lib/tlsrpt/reportd.sqlite";
> +              description = ''
> +                Path to the sqlite database.
> +              '';
> +            };
> +
> +            fetchers = mkOption {
> +              type = types.str;

Yeah, true :)
