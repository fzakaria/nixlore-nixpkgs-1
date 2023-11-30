From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icons: init at unstable-2023-11-30
Date: Thu, 30 Nov 2023 20:53:49 +0000
Message-ID: <271268.rc1411250748@nixpkgs.nixlore.dev>
In-Reply-To: <271268.patch.54992c003306@nixpkgs.nixlore.dev>
References: <271268@nixpkgs.nixlore.dev> <271268.patch.54992c003306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271268#discussion_r1411250748
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/share/icons
> +    cp -r Gruvbox-Plus-Dark $out/share/icons/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Gruvbox Plus icon pack for Linux desktops based on the Gruvbox color theme";

```suggestion
    description = "Icon pack for Linux desktops based on the Gruvbox color theme";
```

I missed this earlier, desc shouldn't have the package name
