From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 18:22:56 +0000
Message-ID: <391402.rc2010716411@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010716411
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -3,58 +3,81 @@
> [...]
> +          Security
> +          storeDir
> +          stateDir
> +          confDir
> +          ;
> +
> +        boehmgc =
> +          # TODO: Why is this called `boehmgc-nix_2_3`?

um. great question. i dont know. probably because it was introduced due to nix 2.3?
