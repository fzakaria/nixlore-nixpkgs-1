From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Sun, 05 Jan 2025 19:09:12 +0000
Message-ID: <371217.rc1903324095@nixpkgs.nixlore.dev>
In-Reply-To: <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
References: <371217@nixpkgs.nixlore.dev> <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371217#discussion_r1903324095
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "Qt based electronics layout and routing application";
> +    longDescription = ''
> +      Qt based Veroboard, Perfboard, and PCB layout and routing application
> +    '';
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ gm6k ];
> +  };

```suggestion
  meta = {
    homepage = "https://sourceforge.net/projects/veroroute/";
    description = "Qt based electronics layout and routing application";
    longDescription = ''
      Qt based Veroboard, Perfboard, and PCB layout and routing application
    '';
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ gm6k ];
  };
```
