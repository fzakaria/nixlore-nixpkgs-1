From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hxtools: init at 2023122
Date: Sat, 24 Aug 2024 17:21:57 +0000
Message-ID: <337016.rc1730046446@nixpkgs.nixlore.dev>
In-Reply-To: <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
References: <337016@nixpkgs.nixlore.dev> <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337016#discussion_r1730046446
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      mit
> +      bsd2Patent
> +      lgpl21Plus
> +      gpl2Plus
> +    ];
> +    maintainers = with maintainers; [ meator ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    homepage = "https://inai.de/projects/hxtools/";
    description = "Collection of small tools over the years by j.eng";
    # Taken from https://codeberg.org/jengelh/hxtools/src/branch/master/LICENSES.txt
    license = with lib.licenses; [
      mit
      bsd2Patent
      lgpl21Plus
      gpl2Plus
    ];
    maintainers = with lib.maintainers; [ meator ];
    platforms = lib.platforms.all;
  };
```
