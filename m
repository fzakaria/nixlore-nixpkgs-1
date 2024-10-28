From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: support registry mirror
Date: Mon, 28 Oct 2024 15:57:23 +0000
Message-ID: <351893.rc1819328487@nixpkgs.nixlore.dev>
In-Reply-To: <351893.rc1819317458@nixpkgs.nixlore.dev>
References: <351893@nixpkgs.nixlore.dev> <351893.rc1819317458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351893#discussion_r1819328487
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -82,6 +82,7 @@
>                  --ignore-scripts \
>                  ${lib.escapeShellArgs filterFlags} \
>                  ${lib.escapeShellArgs pnpmInstallFlags} \
> +                --registry="$NIX_NPM_REGISTRY" \

I tested it and it just uses the default registry.
