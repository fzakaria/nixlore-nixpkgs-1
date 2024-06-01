From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 01 Jun 2024 01:48:51 +0000
Message-ID: <270372.rc1623088814@nixpkgs.nixlore.dev>
In-Reply-To: <270372.r2091918937@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.r2091918937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1623088814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/update.bash b/pkgs/by-name/ne/nexus-mods-app/update.bash
> @@ -0,0 +1,19 @@
> [...]
> +
> +if [[ $version == "$old_version" ]]; then
> +    echo "New version same as old version, nothing to do." >&2
> +    exit 0
> +fi
> +
> +update-source-version "$package" "$version"
> +

```suggestion
nix-update "$package"
```
