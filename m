From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rattler-build: init at 0.29.0
Date: Wed, 13 Nov 2024 10:41:34 +0000
Message-ID: <355402.rc1839952931@nixpkgs.nixlore.dev>
In-Reply-To: <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
References: <355402@nixpkgs.nixlore.dev> <355402.patch.099b6c54fb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355402#discussion_r1839952931
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      "zip-2.2.0" = "sha256-x6hszqwalPolVn9HJMcCx7BApCOwvY4Q0NmVyFh/eEM=";
> +    };
> +  };
> +
> +  doCheck = false;
> +
> +  nativeBuildInputs = [
> +    openssl

```suggestion
```
Builds fine with `openssl` only in the `buildInputs`
