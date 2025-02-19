From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetris: init at 0.1.6
Date: Wed, 19 Feb 2025 15:10:38 +0000
Message-ID: <383351.rc1961864323@nixpkgs.nixlore.dev>
In-Reply-To: <383351.patch.12b7c042bce2@nixpkgs.nixlore.dev>
References: <383351@nixpkgs.nixlore.dev> <383351.patch.12b7c042bce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383351#discussion_r1961864323
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetris/package.nix b/pkgs/by-name/te/tetris/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ];
> +    executableHaskellDepends = [
> +      base
> +      directory
> +      filepath
> +      optparse-applicative
> +    ];
> +    homepage = "https://github.com/samtay/tetris#readme";

```suggestion
    homepage = "https://github.com/samtay/tetris";
    changelog = "https://github.com/samtay/tetris/releases/tag/v${version}";
```
