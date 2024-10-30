From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 03:00:19 +0000
Message-ID: <350177.rc1821792967@nixpkgs.nixlore.dev>
In-Reply-To: <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.patch.6605c7b1d816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1821792967
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    hash = "sha256-JuhhVLpREM9e9UtlDttvFUhHWpH7Sh79OEo1OM4ggKA=";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    alsa-lib
> +    copyDesktopItems

This needs to be in `buildInputs`? I'm asking because I genuinely don't know, I'd expected it to be a build-time thing, not run-time.
