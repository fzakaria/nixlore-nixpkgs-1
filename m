From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Tue, 21 May 2024 05:59:02 +0000
Message-ID: <313278.rc1607686782@nixpkgs.nixlore.dev>
In-Reply-To: <313278.patch.356e13a00c07@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev> <313278.patch.356e13a00c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#discussion_r1607686782
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "raygui";
> +  version = "4.0-unstable-2024-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "raysan5";
> +    repo = "raygui";
> +    rev = "25c8c65a6e5f0f4d4b564a0343861898c6f2778b";

```suggestion
    rev = "refs/tags/${version}";
```
