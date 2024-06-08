From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cal3d: init at 0.120
Date: Sat, 08 Jun 2024 01:48:54 +0000
Message-ID: <283595.rc1631813725@nixpkgs.nixlore.dev>
In-Reply-To: <283595.patch.525c95687d0d@nixpkgs.nixlore.dev>
References: <283595@nixpkgs.nixlore.dev> <283595.patch.525c95687d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283595#discussion_r1631813725
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cal3d/package.nix b/pkgs/by-name/ca/cal3d/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/mp3butcher/Cal3D/blob/${finalAttrs.src.rev}/cal3d/ChangeLog";
> +    description = "3D character animation library";
> +    homepage = "https://mp3butcher.github.io/Cal3D";
> +    license = lib.licenses.lgpl3;
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    broken = stdenv.isDarwin;
```
