From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: init at 0.13.0-alpha.0
Date: Wed, 08 May 2024 16:15:59 +0000
Message-ID: <310141.rc1594294301@nixpkgs.nixlore.dev>
In-Reply-To: <310141.r2046093448@nixpkgs.nixlore.dev>
References: <310141@nixpkgs.nixlore.dev> <310141.r2046093448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310141#discussion_r1594294301
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/default.nix b/pkgs/by-name/ke/keto/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "keto";
> +    rev = "v${version}";
> +    sha256 = "sha256-0yylaaXogN2HWXY8Tb7ScN4jdyeHecJ0gBYlVvcwaNE=";
> +  };
> +
> +  vendorHash = "sha256-lgwV4Ysjmd9e850Rf5c0wSZtMW3U34/piwwG7dQEUV4=";
> +
> +  tags = [ "sqlite" "json1" "hsm" ];

```suggestion
  tags = [
    "sqlite"
    "json1"
    "hsm"
  ];
```
