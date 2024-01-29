From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.34.2 -> 7.38.2
Date: Mon, 29 Jan 2024 15:26:00 +0000
Message-ID: <279705.rc1469763130@nixpkgs.nixlore.dev>
In-Reply-To: <279705.patch.1eca3fd31ccd@nixpkgs.nixlore.dev>
References: <279705@nixpkgs.nixlore.dev> <279705.patch.1eca3fd31ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279705#discussion_r1469763130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/brlcad/default.nix b/pkgs/applications/graphics/brlcad/default.nix
> @@ -11,17 +12,18 @@
> [...]
>      rev = "refs/tags/rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
> -    hash = "sha256-oafu255xElEIk8p4yvNyR2maykUfxQui/L5MkicA+JA=";
> +    hash = "sha256-Q6+PewMuEqsysq2/gS1VoMJfTBU7U/4tDm0XgNch/pI=";
>    };
>  
>    nativeBuildInputs = [
>      cmake
> +    patchelf  # TODO remove

```suggestion
```
that's part of stdenv
