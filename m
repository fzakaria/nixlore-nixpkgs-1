From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicago95-gtk-theme: init at 3.0.1
Date: Sun, 22 Jun 2025 02:27:57 +0000
Message-ID: <418440.rc2160203380@nixpkgs.nixlore.dev>
In-Reply-To: <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev> <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440#discussion_r2160203380
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/share/themes
> +    cp -a Theme/Chicago95 $out/share/themes
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A rendition of everyone's favorite 1995 Microsoft operating system for Linux";
> +    homepage = "https://github.com/grassmunk/Chicago95";

```suggestion
    homepage = "https://github.com/grassmunk/Chicago95";
    changelog = "https://github.com/grassmunk/Chicago95/releases/tag/v${finalAttrs.version}";
```
