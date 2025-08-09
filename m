From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.10.1
Date: Sat, 09 Aug 2025 09:03:19 +0000
Message-ID: <408992.rc2264614988@nixpkgs.nixlore.dev>
In-Reply-To: <408992.patch.382820ed2be8@nixpkgs.nixlore.dev>
References: <408992@nixpkgs.nixlore.dev> <408992.patch.382820ed2be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408992#discussion_r2264614988
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +      #!nix-shell -i bash -p curl jq nix-update
> +      version=$(curl -s https://d.defold.com/editor-alpha/info.json | jq -r .version)
> +      nix-update defold --version "$version"
> +    '';
> +  };
> +
> +  meta = {
> +    description = "The game engine for high-performance cross-platform games";

```suggestion
    description = "Game engine for high-performance cross-platform games";
```
Not start with the definite or an indefinite article.
