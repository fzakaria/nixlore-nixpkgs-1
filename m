From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Thu, 31 Oct 2024 03:28:58 +0000
Message-ID: <350177.rc1823731303@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1821792967@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1821792967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1823731303
X-GitHub-Login: l0b0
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

Thanks! Is `strictDeps` documented anywhere? It seems like it should be, but there's nothing in https://nixos.org/manual/nixpkgs/stable/. Also, I don't see anything interesting in the build output after adding `strictDeps = true`, so can I assume there's nothing wrong?
