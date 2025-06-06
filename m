From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 13:50:18 +0000
Message-ID: <414522.rc2132239937@nixpkgs.nixlore.dev>
In-Reply-To: <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132239937
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    owner = "inngest";
> +    repo = "inngest";
> +    tag = "v${version}";
> +    hash = "sha256-6K8Tshdg0WjQ2yWMY6bLKJOzY0H+vwrLyLQvN2D4758=";
> +  };
> +
> +  pnpm = pnpm_8.override {
> +    version = "8.15.8";

Why does this need to be 8.15.8 specifically? `pnpm_8` is currently at `8.15.9` which shouldn't cause any breakages
