From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-kvantum: init at 1.1
Date: Wed, 30 Oct 2024 11:37:40 +0000
Message-ID: <346494.rc1822436075@nixpkgs.nixlore.dev>
In-Reply-To: <346494.patch.4e0dbd3f396a@nixpkgs.nixlore.dev>
References: <346494@nixpkgs.nixlore.dev> <346494.patch.4e0dbd3f396a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346494#discussion_r1822436075
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-kvantum/package.nix b/pkgs/by-name/gr/gruvbox-kvantum/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "Gruvbox themes for kvantum";
> +      homepage = "https://github.com/sachnr/gruvbox-kvantum-themes";
> +      license = licenses.gpl3;
> +      platforms = platforms.linux;
> +      maintainers = [ ];
> +    };

```suggestion
    meta = {
      description = "Gruvbox themes for kvantum";
      homepage = "https://github.com/sachnr/gruvbox-kvantum-themes";
      license = lib.licenses.gpl3;
      platforms = lib.platforms.linux;
      maintainers = [ ];
    };
```
