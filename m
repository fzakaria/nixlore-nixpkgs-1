From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sly: init at 0.4.0
Date: Thu, 31 Oct 2024 09:54:12 +0000
Message-ID: <347183.rc1824176656@nixpkgs.nixlore.dev>
In-Reply-To: <347183.patch.cff9234310a7@nixpkgs.nixlore.dev>
References: <347183@nixpkgs.nixlore.dev> <347183.patch.cff9234310a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347183#discussion_r1824176656
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    autoPatchelfHook
> +  ];
> +
> +  postInstall = ''
> +    install -Dm0644 ${src}/packaging/linux/page.kramo.Sly.svg $out/share/icons/hicolor/symbolic/apps/page.kramo.Sly.svg

```suggestion
    install -Dm0644 ${src}/packaging/linux/page.kramo.Sly.svg $out/share/icons/hicolor/scalable/apps/page.kramo.Sly.svg
```
