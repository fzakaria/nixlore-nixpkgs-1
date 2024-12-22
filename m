From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigpemu: init at 1.17
Date: Sun, 22 Dec 2024 05:59:28 +0000
Message-ID: <366367.rc1894796606@nixpkgs.nixlore.dev>
In-Reply-To: <366367.patch.2f9ab0414f3e@nixpkgs.nixlore.dev>
References: <366367@nixpkgs.nixlore.dev> <366367.patch.2f9ab0414f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366367#discussion_r1894796606
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bigpemu/package.nix b/pkgs/by-name/bi/bigpemu/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      license = licenses.unfree;
> +      maintainers = [
> +        maintainers.tombert
> +        maintainers.hughobrien
> +      ];
> +      platforms = [ "x86_64-linux" ];
> +    };
> +  };

```suggestion
    meta = {
      description = "Atari Jaguar Emulator (BigPEmu) by Richard Whitehouse";
      homepage = "https://www.richwhitehouse.com/jaguar/index.php";
      license = lib.licenses.unfree;
      maintainers = with lib.maintainers [
         tombert
         hughobrien
      ];
      platforms = [ "x86_64-linux" ];
    };
  };
```
