From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Wed, 10 Apr 2024 04:19:33 +0000
Message-ID: <302104.rc1558818742@nixpkgs.nixlore.dev>
In-Reply-To: <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1558818742
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    owner = "ic005k";
> +    repo = "Xiasl";
> +    rev = finalAttrs.version;
> +    hash = "sha256-6RJeNLgeFchCjYLcwKgGtV0dLyHO7gYpIpo/3BBh/wM=";
> +  };
> +
> +  buildInputs = [
> +    qt5.qtbase

```suggestion
    libsForQt5.qtbase
```

Also for other `qt5.*` package. `qt5` in the input should be removed as well.
