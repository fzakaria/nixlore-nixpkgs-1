From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csmash: init at 0.6.6
Date: Mon, 20 Nov 2023 13:19:51 +0000
Message-ID: <268627.rc1399197244@nixpkgs.nixlore.dev>
In-Reply-To: <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
References: <268627@nixpkgs.nixlore.dev> <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268627#discussion_r1399197244
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csmash/package.nix b/pkgs/by-name/cs/csmash/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Cannon Smash - a 3D table tennis game";
> +    homepage = "https://cannonsmash.sourceforge.net";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl2Plus;
```
