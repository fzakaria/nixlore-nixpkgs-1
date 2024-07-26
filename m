From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttf-indic fonts
Date: Fri, 26 Jul 2024 03:36:32 +0000
Message-ID: <330050.rc1692446061@nixpkgs.nixlore.dev>
In-Reply-To: <330050.r2200847932@nixpkgs.nixlore.dev>
References: <330050@nixpkgs.nixlore.dev> <330050.r2200847932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330050#discussion_r1692446061
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ttf-indic/default.nix b/pkgs/data/fonts/ttf-indic/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.indlinux.org/wiki/index.php/Downloads";
> +    description = "Indic Opentype Fonts collection";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.akssri ];
> +  };

```suggestion
  meta = {
    homepage = "https://www.indlinux.org/wiki/index.php/Downloads";
    description = "Indic Opentype Fonts collection";
    license = lib.licenses.gpl2Only;
    maintainers = [ lib.maintainers.akssri ];
    platforms = lib.platforms.all;
  };
```
