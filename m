From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgui: init at 0.1.6
Date: Sat, 02 Nov 2024 08:38:53 +0000
Message-ID: <352986.rc1826527116@nixpkgs.nixlore.dev>
In-Reply-To: <352986.patch.35fb000eebeb@nixpkgs.nixlore.dev>
References: <352986@nixpkgs.nixlore.dev> <352986.patch.35fb000eebeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352986#discussion_r1826527116
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprgui/package.nix b/pkgs/by-name/hy/hyprgui/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    install -Dm644 -t $out/usr/share/icons hyprgui.png
> +    install -Dm644 -t $out/usr/share/applications hyprgui.desktop
> +  '';
> +
> +  meta = {
> +    description = "GUI for configuring Hyprland written in Rust";
> +    homepage = "https://github.com/hyprutils/hyprgui";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```
