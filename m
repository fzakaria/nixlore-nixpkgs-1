From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Wed, 16 Oct 2024 22:02:24 +0000
Message-ID: <349149.rc1803848551@nixpkgs.nixlore.dev>
In-Reply-To: <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.patch.60bc80aa5cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1803848551
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +  yq-go,
> +  settings ? { },
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dashy-ui";

This note can be removed once a full release comes, but I think it should stay as is for the current PR; the update cycle is somewhat slow at the moment.
