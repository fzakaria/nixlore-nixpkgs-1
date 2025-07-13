From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sun, 13 Jul 2025 01:10:34 +0000
Message-ID: <424686.rc2203040805@nixpkgs.nixlore.dev>
In-Reply-To: <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev> <424686.patch.5b0ee73c31b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#discussion_r2203040805
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    ### Other libs
> +    libxkbcommon
> +    nss
> +    glib
> +    at-spi2-atk
> +    cups
> +    gtk3
> +    nwjs ### For libffmpeg.so

```suggestion
    nwjs # For libffmpeg.so
```
