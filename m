From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sun, 28 Jul 2024 21:59:16 +0000
Message-ID: <324452.rc1694344248@nixpkgs.nixlore.dev>
In-Reply-To: <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1694344248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-uym93mYmVj9UxT8RbwdRUyIPrQX7nZTNWUUVjxCQmVU=";
> +  };
> +  nativeBuildInputs = [
> +    qt5.wrapQtAppsHook
> +    cmake
> +    spdlog
> +    curlpp.src
> +    curl

```suggestion
    cmake
```
