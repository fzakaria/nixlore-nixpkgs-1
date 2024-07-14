From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 14 Jul 2024 23:04:00 +0000
Message-ID: <326677.rc1677222233@nixpkgs.nixlore.dev>
In-Reply-To: <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1677222233
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      --replace-fail "@out@" "${placeholder "out"}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/hex007/freej2me";
> +    description = "A free J2ME emulator with libretro, awt and sdl2 frontends";

```suggestion
    description = "Free J2ME emulator with libretro, awt and sdl2 frontends";
```
