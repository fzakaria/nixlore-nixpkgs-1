From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fcitx5-rose-pine
Date: Fri, 01 Mar 2024 02:25:19 +0000
Message-ID: <292478.rc1508409316@nixpkgs.nixlore.dev>
In-Reply-To: <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev> <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478#discussion_r1508409316
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fcitx5 themes based on Rosé Pine";
> +    homepage = "https://github.com/rose-pine/fcitx5";
> +    maintainers = with maintainers; [ RoseHobgoblin ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Fcitx5 themes based on Rosé Pine";
    homepage = "https://github.com/rose-pine/fcitx5";
    maintainers = with lib.maintainers; [ RoseHobgoblin ];
    platforms = lib.platforms.all;
  };
```
