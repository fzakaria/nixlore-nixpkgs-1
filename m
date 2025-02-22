From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.helium: init at 5.1.1
Date: Sat, 22 Feb 2025 16:31:36 +0000
Message-ID: <382605.rc1966551217@nixpkgs.nixlore.dev>
In-Reply-To: <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
References: <382605@nixpkgs.nixlore.dev> <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382605#discussion_r1966551217
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-6RvHlcOhO9vnT7QF1Zl/R23ZdY6fSa63wwyRwSXS8J8=";
> +  };
> +
> +  dependencies = [
> +    python3Packages.selenium
> +  ];
> +

```suggestion
  pythonImportsCheck = [ "helium" ];
```
