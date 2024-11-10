From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 12:20:57 +0000
Message-ID: <354978.rc1835680366@nixpkgs.nixlore.dev>
In-Reply-To: <354978.patch.030e6a50e063@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.patch.030e6a50e063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835680366
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -1,84 +1,89 @@
> [...]
> +    depsBuildBuild = [
> +      bun
> +      nodejs-slim
>      ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> +    configurePhase = ''

What are these doing? use buildNpmPackage instead. This is stupid. The best solution for you is keep my webui.
