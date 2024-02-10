From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Sat, 10 Feb 2024 15:12:27 +0000
Message-ID: <284617.rc1485161712@nixpkgs.nixlore.dev>
In-Reply-To: <284617.rc1470090080@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.rc1470090080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1485161712
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  meta = with lib; {
> +    description = "Recolors of the original Afterglow Cursors";
> +    homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +  };
> +}

> I'm having a bit of a hard time understanding the `-T` flag from the manpage, but `ln -s` will make a symlink (minimal pointer or shortcut that just references the real location of the directory or file), such that we don't keep two copies of the same files.

What I don't understand is the resulting directories. I expect to have `cursors` and `index.theme` inside, as example:
```
result/share/icons/Afterglow-Recolored-Catppuccin-Flamingo
```
instead, they are in:
```
result/share/icons/Afterglow-Recolored-Catppuccin-Flamingo/dist-cat-flamingo
```
