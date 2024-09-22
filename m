From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 12:10:55 +0000
Message-ID: <343618.rc1770538558@nixpkgs.nixlore.dev>
In-Reply-To: <343618.rc1769697937@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev> <343618.rc1769697937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1770538558
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sparseCheckout = [ "cli" ];
> +  };
> +
> +  modRoot = "./cli";
> +
> +  vendorHash = "sha256-Gg1mifMVt6Ma8yQ/t0R5nf6NXbzLZBpuZrYsW48p0mw=";
> +
> +  CGO_ENABLED = 0;

I got the following error with this change:
> error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - CGO_ENABLED: in `env`: 0; in derivation arguments: 1
