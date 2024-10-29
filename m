From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geis: fix build
Date: Tue, 29 Oct 2024 15:18:39 +0000
Message-ID: <352096.rc1821012105@nixpkgs.nixlore.dev>
In-Reply-To: <352096.patch.98cf19e7ad6d@nixpkgs.nixlore.dev>
References: <352096@nixpkgs.nixlore.dev> <352096.patch.98cf19e7ad6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352096#discussion_r1821012105
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Library for input gesture recognition";
> +    homepage = "https://launchpad.net/geis";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
    pkgConfigModules = [ "libgeis" ];
  };
```
