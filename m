From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl_gamecontrollerdb: init at 0-unstable-2025-06-14
Date: Wed, 13 Nov 2024 17:09:29 +0000
Message-ID: <348358.rc1840850545@nixpkgs.nixlore.dev>
In-Reply-To: <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
References: <348358@nixpkgs.nixlore.dev> <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348358#discussion_r1840850545
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "A community sourced database of game controller mappings to be used with SDL2 and SDL3 Game Controller functionality";

```suggestion
    description = "Community sourced database of game controller mappings to be used with SDL2 and SDL3 Game Controller functionality";
```

Remove indefinite article from description.
