From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 20 Nov 2024 23:02:07 +0000
Message-ID: <356873.rc1851093858@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851041929@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851041929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851093858
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +      inherit version src;
> +      hash = "sha256-5IqIUwVvufrws6/xpCAilmgRNG4mUGX8NXajZcVZypM=";
> +    };
> +
> +    nativeBuildInputs = [
> +      nodejs
> +      pnpm_9.configHook
> +      cargo-tauri.hook

I think it's more important to use the standardized Nix tooling. All the icons are only 56 kb.
