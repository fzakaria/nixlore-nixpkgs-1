From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sat, 19 Apr 2025 14:23:03 +0000
Message-ID: <394476.rc2051492835@nixpkgs.nixlore.dev>
In-Reply-To: <394476.rc2051492476@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.rc2051492476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2051492835
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r cutentr $out/bin
> +
> +    mkdir -p $out/share/icons/hicolor/"512"x"512"/apps
> +    cp ${icon} $out/share/icons/hicolor/"512"x"512"/apps/cutentr.svg

also
```suggestion
    cp ${icon} $out/share/icons/hicolor/scalable/apps/cutentr.svg
```
