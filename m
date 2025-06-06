From: "highjeans" <highjeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 13:55:07 +0000
Message-ID: <414522.rc2132248275@nixpkgs.nixlore.dev>
In-Reply-To: <414522.rc2132239937@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.rc2132239937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132248275
X-GitHub-Login: highjeans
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

It doesn't cause any breakages but it will not build. The package.json in the repo specifically requests `8.15.8` and will not build otherwise.
