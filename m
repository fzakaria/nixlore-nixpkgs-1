From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzmenu: init at 0.2.1
Date: Tue, 10 Jun 2025 06:54:47 +0000
Message-ID: <415411.rc2137060754@nixpkgs.nixlore.dev>
In-Reply-To: <415411.patch.56aee41960cb@nixpkgs.nixlore.dev>
References: <415411@nixpkgs.nixlore.dev> <415411.patch.56aee41960cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415411#discussion_r2137060754
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bz/bzmenu/package.nix b/pkgs/by-name/bz/bzmenu/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    longDescription = ''
> +      Use `bzmenu --launcher <launcher command>`
> +      Supported launchers are: `dmenu`, `fuzzel`, `rofi`, `walker` and `custom` with `stdin`
> +      for details refer to https://github.com/e-tho/bzmenu/blob/main/README.md#usage
> +    '';
> +    mainProgram = "bzmenu";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/e-tho/bzmenu/blob/90d0da3fce6e2c9c7fde307624a24dbcf16b1e0c/README.md?plain=1#L151
