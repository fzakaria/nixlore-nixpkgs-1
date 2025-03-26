From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Wed, 26 Mar 2025 21:21:58 +0000
Message-ID: <393351.rc2015016208@nixpkgs.nixlore.dev>
In-Reply-To: <393351.patch.aafb6e2c8d3a@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.patch.aafb6e2c8d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2015016208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "cadwyn" ];
> +
> +  meta = {
> +    description = "Production-ready community-driven modern Stripe-like API versioning in FastAPI";
> +    homepage = "https://github.com/zmievsa/cadwyn";

```suggestion
    homepage = "https://github.com/zmievsa/cadwyn";
    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${version}";
```
