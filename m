From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chicago95: init at 3.0.1
Date: Tue, 20 Aug 2024 12:03:26 +0000
Message-ID: <335968.rc1723194936@nixpkgs.nixlore.dev>
In-Reply-To: <335968@nixpkgs.nixlore.dev>
References: <335968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335968#discussion_r1723194936
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chicago95/default.nix b/pkgs/data/themes/chicago95/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    homepage = "https://github.com/grassmunk/Chicago95";
> +    license = with licenses; [
> +      gpl3Plus
> +      mit
> +    ];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ GabrielMaguire ];
> +  };

```suggestion
  meta = {
    description = "Windows 95 theme for linux";
    homepage = "https://github.com/grassmunk/Chicago95";
    license = with lib.licenses; [
      gpl3Plus
      mit
    ];
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ GabrielMaguire ];
  };
```
