From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 15:23:45 +0000
Message-ID: <324452.rc1667381921@nixpkgs.nixlore.dev>
In-Reply-To: <324452.r2161544446@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.r2161544446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1667381921
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arma3-unix-launcher/default.nix b/pkgs/games/arma3-unix-launcher/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  buildDayZLauncher ? false,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "arma3-unix-launcher";
> +  version = "383-unstable-2024-07-05";
> +  src = fetchFromGitHub {
> +    owner = "muttleyxd";
> +    repo = pname;

```suggestion
    repo = finalAttrs.pname;
```
