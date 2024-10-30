From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 13:58:10 +0000
Message-ID: <350177.rc1822701177@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1821792967@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1821792967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1822701177
X-GitHub-Login: SuperSandro2000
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

It should be in nativeBuildInputs
