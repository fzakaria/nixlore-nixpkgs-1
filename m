From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: init at 1.34.2
Date: Sun, 10 Nov 2024 13:06:04 +0000
Message-ID: <354111.rc1835691882@nixpkgs.nixlore.dev>
In-Reply-To: <354111.patch.358c74b3328b@nixpkgs.nixlore.dev>
References: <354111@nixpkgs.nixlore.dev> <354111.patch.358c74b3328b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354111#discussion_r1835691882
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    npm run sandbox:bundle-libraries --workspace=packages/bruno-js
> +
> +    runHook postBuild
> +  '';
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  preFixup = ''

```suggestion
  postInstall = ''
```
