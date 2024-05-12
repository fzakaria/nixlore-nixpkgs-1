From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: unstable-2022-04-11 -> 1.4.rc2-unstable-2024-05-12
Date: Sun, 12 May 2024 21:53:11 +0000
Message-ID: <310821.rc1597721984@nixpkgs.nixlore.dev>
In-Reply-To: <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
References: <310821@nixpkgs.nixlore.dev> <310821.patch.5ca93445d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310821#discussion_r1597721984
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -48,20 +49,22 @@ let
> [...]
> +    rev = "7b678f26e07faeeea7c3fc61d147c9693e29aa32";
> +    sha256 = "sha256-bId2CxtAb6iP4Vhhg30xA+bKicFJq+0gDPRYJyqV8XY=";
>    };
>  
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    git

```suggestion
```
does not appear to be needed.
