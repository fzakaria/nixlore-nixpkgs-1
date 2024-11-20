From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Wed, 20 Nov 2024 22:11:33 +0000
Message-ID: <357156.rc1851046661@nixpkgs.nixlore.dev>
In-Reply-To: <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev> <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#discussion_r1851046661
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  cargoPatches = [
> +    # https://github.com/kardwen/passepartui/pull/3
> +    (fetchpatch {
> +      url = "https://github.com/kardwen/passepartui/commit/a77e01facc27c5019c1511b41cc07a7231eb84c1.patch";
> +      hash = "sha256-BWI9KkHELgJmWcdSaS51yj+W+11PdBpncwyf9SwYhHw=";
> +    })
> +  ];

```suggestion
```
