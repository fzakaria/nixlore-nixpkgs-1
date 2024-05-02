From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 3.3.5 -> 3.3.6
Date: Thu, 02 May 2024 12:06:10 +0000
Message-ID: <308334.rc1587526166@nixpkgs.nixlore.dev>
In-Reply-To: <308334.patch.9eb709112315@nixpkgs.nixlore.dev>
References: <308334@nixpkgs.nixlore.dev> <308334.patch.9eb709112315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308334#discussion_r1587526166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -47,10 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      x86_64-linux = "sha256-K2yJdoi+bJpz0Xf2MHlFzQXbP+H3uVE2hYfkzoB7vBE=";
> -      aarch64-linux = "sha256-ZiA6XKPnkoAl9m2vEJth2wyDxj61Efye4cUk+76znnM=";
> -      x86_64-darwin = "sha256-wh5Y47c5qD2PctROP9AWqLDs7H5S2/8X0zxkSMkr1xQ=";
> -      aarch64-darwin = "sha256-e2h4bLVnSEtZcHERsfkNmawgxQHQXxgXrNlFKB+IRTw=";
> +      x86_64-linux = "sha256-bujlQxP6Lr3qPUDxYXKyb702ZJY/xbuCsu3wVDhcb+8=";
> +      aarch64-linux = "sha256-0kyjjttpXpFVhdza5NAjGrRn++qc/N5/u2dQl7VufLE=";
> +      x86_64-darwin = "sha256-wh5Y47c5qD2PctROP6AWqLDs7H5S2/8X0zxkSMkr1xQ=";
> +      aarch64-darwin = "sha256-e3h5bLVnSEtZcHERsfkNmawgxQHQXxgXrNlFKB+IRTw=";

```suggestion
      aarch64-darwin = "sha256-wbfjzoGa/6vIlOOVX3bKNQ2uxzph3WSofo3MGXqA6yQ=";
```
