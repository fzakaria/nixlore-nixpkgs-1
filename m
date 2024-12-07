From: "sernl" <sernl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Sat, 07 Dec 2024 09:24:10 +0000
Message-ID: <362297.rc1874383864@nixpkgs.nixlore.dev>
In-Reply-To: <362297.rc1874054482@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.rc1874054482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874383864
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    makeWrapper
> +    nodejs
> +    yarn
> +    yarnBuildHook
> +    yarnConfigHook
> +    yarnInstallHook
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
> +  autoPatchelfIgnoreMissingDeps = [ "*" ];

My apologies, this was left from another package that I was working on to also submit as a nixpkg. I've removed it
