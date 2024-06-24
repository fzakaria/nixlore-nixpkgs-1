From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Mon, 24 Jun 2024 04:28:34 +0000
Message-ID: <317006.rc1650318322@nixpkgs.nixlore.dev>
In-Reply-To: <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev> <317006.patch.32ad702bf48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#discussion_r1650318322
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glrnvim/package.nix b/pkgs/by-name/gl/glrnvim/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 glrnvim.desktop -t $out/share/applications
> +    install -Dm644 glrnvim.svg $out/share/icons/hicolor/scalable/apps/glrnvim.svg
> +  '';
> +
> +  meta = {
> +    description = "really fast & stable neovim GUI could be accelerated by GPU";

```suggestion
    description = "Really fast & stable neovim GUI which could be accelerated by GPU";
```
