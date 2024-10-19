From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-bsp-layout: init at 2.1.0
Date: Sat, 19 Oct 2024 08:08:31 +0000
Message-ID: <349430.rc1807237438@nixpkgs.nixlore.dev>
In-Reply-To: <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
References: <349430@nixpkgs.nixlore.dev> <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349430#discussion_r1807237438
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-CtVyRwfIS8R48LUecKXoak+HHB5yNZ5RgguIWOhyFA8=";
> +
> +  meta = {
> +    homepage = "https://github.com/areif-dev/river-bsp-layout";
> +    description = "Binary space partition / grid layout manager for River WM";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ areif-dev ];
> +    mainProgram = "river-bsp-layout";

```suggestion
    mainProgram = "river-bsp-layout";
    platforms = lib.platforms.linux;
```

Since river is only available on Linux now.
