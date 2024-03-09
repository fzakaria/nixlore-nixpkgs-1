From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sat, 09 Mar 2024 13:20:50 +0000
Message-ID: <292581.rc1518572263@nixpkgs.nixlore.dev>
In-Reply-To: <292581.patch.ce9915994894@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev> <292581.patch.ce9915994894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#discussion_r1518572263
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabird/package.nix b/pkgs/by-name/se/seabird/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    copyDesktopItems
> +    libxml2
> +    pkg-config
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    glibc

```suggestion
```

`glibc` being the standard C library on Linux, you'll expect it to be implicitly included in any derivation requiring compilations.

(Also, adding this could prevent the package from working on other platforms.)
