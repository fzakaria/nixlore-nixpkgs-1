From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oil: rename to oil-python, oil: init at 0.20.0
Date: Thu, 08 Feb 2024 09:11:15 +0000
Message-ID: <284046.rc1482636909@nixpkgs.nixlore.dev>
In-Reply-To: <284046.patch.d339fffc7d51@nixpkgs.nixlore.dev>
References: <284046@nixpkgs.nixlore.dev> <284046.patch.d339fffc7d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284046#discussion_r1482636909
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    _build/oils.sh
> +  '';
> +
> +  installPhase = ''
> +    ./install

```suggestion
    runHook preInstall
    
    ./install
    
    runHook postInstall
```
