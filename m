From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 23:07:29 +0000
Message-ID: <376299.rc2838628753@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2837624921@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2837624921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838628753
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +            '';
> +
> +          # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
> +          installPhase =
> +            args.installPhase or ''
> +              runHook preInstall
> +
> +              tar --sort=name \

But this is done in cargo setup hook, node hook so this is fine. Resolving.
