From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Wed, 16 Oct 2024 22:05:11 +0000
Message-ID: <349149.rc1803850656@nixpkgs.nixlore.dev>
In-Reply-To: <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1803850656
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +  yq-go,
> +  settings ? { },
> +}:
> +stdenv.mkDerivation (finalAttrs: {

I named the package `dashy-ui` rather than `dashy`, similar to `netbird-ui`. I chose `-ui` because it's not exactly the same as `dashy` as it's used in docker; this is a static web app rather than a full node server/package/etc.
