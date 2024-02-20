From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sopwith: init at 2.3.0
Date: Tue, 20 Feb 2024 12:04:26 +0000
Message-ID: <290116.rc1495705830@nixpkgs.nixlore.dev>
In-Reply-To: <290116.r1890254546@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev> <290116.r1890254546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116#discussion_r1495705830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sopwith/default.nix b/pkgs/games/sopwith/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://github.com/fragglet/sdl-sopwith/archive/refs/tags/sdl-sopwith-${version}.tar.gz";
> +    hash = "sha256-3jIlB9AyWbevtYGEAIlNH6GIUKutEMRtRzay39ByMdg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoconf
> +    automake

```suggestion
    autoreconfHook
    pkg-config
```
