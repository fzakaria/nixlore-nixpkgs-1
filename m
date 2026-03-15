From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 15 Mar 2026 15:51:47 +0000
Message-ID: <423945.rc2936925017@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2936925017
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen
> +    libxslt
> +    pkg-config
> +    qt6.wrapQtAppsHook

```suggestion
    qt6.wrapQtAppsHook
    shared-mime-info
```
It turns out `shared-mime-info` is not needed at runtime.
