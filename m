From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Thu, 01 Feb 2024 23:36:18 +0000
Message-ID: <280874.rc1475312665@nixpkgs.nixlore.dev>
In-Reply-To: <280874.patch.1cc61aba47f6@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.patch.1cc61aba47f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1475312665
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    cp -r * $out/share/icons/antu-icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "A smooth icon theme designed for Plasma Desktop";
> +    homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
> +    license = licenses.cc-by-nc-sa-30;
> +    platforms = platforms.linux;

I think icons can be useful anywhere, even though things like `index.theme` might target linux-based graphical systems.

```suggestion
    platforms = platforms.all;
```
