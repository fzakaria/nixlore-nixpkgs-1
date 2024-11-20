From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 20 Nov 2024 22:06:28 +0000
Message-ID: <356873.rc1851041929@nixpkgs.nixlore.dev>
In-Reply-To: <356873.r2449780255@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.r2449780255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851041929
X-GitHub-Login: ImUrX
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

using the .deb for builds kinda ruins the point of using a scalable icon, as Tauri only ships PNG icons on their debs even though we have an SVG so there is no need of bloat like that
