From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niriswitcher: init at 0.5.2
Date: Mon, 26 May 2025 09:11:44 +0000
Message-ID: <410762.rc2106901779@nixpkgs.nixlore.dev>
In-Reply-To: <410762.patch.c9c97fa99eb1@nixpkgs.nixlore.dev>
References: <410762@nixpkgs.nixlore.dev> <410762.patch.c9c97fa99eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410762#discussion_r2106901779
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niriswitcher/package.nix b/pkgs/by-name/ni/niriswitcher/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Application switcher for niri";
> +    homepage = "https://github.com/isaksamsten/niriswitcher";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ bokicoder ];
> +    mainProgram = "niriswitcher";

```suggestion
    mainProgram = "niriswitcher";
    platforms = lib.platforms.linux;
```

Don't build for macOS
