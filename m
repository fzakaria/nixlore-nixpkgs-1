From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-shear: init at 0.0.24
Date: Thu, 11 Apr 2024 20:32:11 +0000
Message-ID: <303399.rc1561645693@nixpkgs.nixlore.dev>
In-Reply-To: <303399.patch.da9975eb4d2d@nixpkgs.nixlore.dev>
References: <303399@nixpkgs.nixlore.dev> <303399.patch.da9975eb4d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303399#discussion_r1561645693
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-shear/package.nix b/pkgs/by-name/ca/cargo-shear/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-shear";
> +  version = "0.0.24";
> +
> +  src = fetchFromGitHub {
> +    owner = "Boshen";
> +    repo = pname;

```suggestion
    repo = "cargo-shear";
```

`repo = pname` is considered an anti-pattern.
