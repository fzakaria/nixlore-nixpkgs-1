From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] learn6502: init at 0.2.0
Date: Thu, 22 May 2025 07:28:08 +0000
Message-ID: <409659.rc2101842914@nixpkgs.nixlore.dev>
In-Reply-To: <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
References: <409659@nixpkgs.nixlore.dev> <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409659#discussion_r2101842914
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    yarn-berry.yarnBerryConfigHook
> +    meson
> +    ninja
> +    blueprint-compiler
> +    gtksourceview5

should be in `buildInputs`. Please add `strictDeps = true`
