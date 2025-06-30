From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Mon, 30 Jun 2025 23:09:50 +0000
Message-ID: <421352.rc2176124168@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#discussion_r2176124168
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kurva/package.nix b/pkgs/by-name/ku/kurva/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "KDE Plasma widget displaying cava audio visualizations. Requires `cava`, `qt6.qtwebsockets` and `(python3.withPackages (ps: [ps.websockets]))` to be installed.";
> +    homepage = "https://github.com/luisbocanegra/kurva";
> +    changelog = "https://github.com/luisbocanegra/kurva/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/luisbocanegra/kurva/releases/tag/v${finalAttrs.version}";
```
