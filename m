From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Sun, 05 Apr 2026 16:47:38 +0000
Message-ID: <404187.rc3037084032@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.594027099fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r3037084032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/package.nix b/pkgs/by-name/su/suwayomi-webui/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  husky,
> +  tsx,
> +  _experimental-update-script-combinators,
> +  nix-update-script,
> +
> +  # The next release of suwayomi-webui
> +  # will use nodejs_24
> +  nodejs ? nodejs_22,

```suggestion
```
