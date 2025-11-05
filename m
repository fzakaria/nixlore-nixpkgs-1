From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 13:16:55 +0000
Message-ID: <404187.rc2494441994@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2494441994
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    yarnConfigHook
> +    yarnBuildHook
> +    yarnInstallHook
> +
> +    nodejs_22

You should have a variable `nodejs` declared at the top of the package to modify its version only once when needed
