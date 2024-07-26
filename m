From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Fri, 26 Jul 2024 21:41:56 +0000
Message-ID: <310474.rc1693629164@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1693629164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    dpkg -x $src ./todesk-src
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +        runHook preInstall
> +        mkdir "$out"
> +        cp -r todesk-src/* "$out"

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir "$out"
    cp -r todesk-src/* "$out"
```
