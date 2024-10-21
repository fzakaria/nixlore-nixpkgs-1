From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Mon, 21 Oct 2024 14:37:33 +0000
Message-ID: <349521.rc1808954280@nixpkgs.nixlore.dev>
In-Reply-To: <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev> <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#discussion_r1808954280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +        runHook preBuild
> +        tsc -b server
> +        ls -la dist/server/src
> +        cat dist/server/src/banner.js
> +        esbuild dist/server/src/server.js --bundle --banner:js="$(cat dist/server/src/banner.js)" --resolve-extensions=.js --outfile=dist/index.js --platform=node
> +        ls -la
> +        runHook postBuild
> +    >>>>>>> 95143e16ffb5 (angular-language-server: manual build with esbuild)

```suggestion
```
