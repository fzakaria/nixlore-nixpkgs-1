From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtlamr: init at 0.9.3-unstable-2023-08-13
Date: Tue, 10 Sep 2024 13:52:12 +0000
Message-ID: <340833.rc1752024127@nixpkgs.nixlore.dev>
In-Reply-To: <340833.patch.e49b60f62705@nixpkgs.nixlore.dev>
References: <340833@nixpkgs.nixlore.dev> <340833.patch.e49b60f62705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340833#discussion_r1752024127
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtlamr/package.nix b/pkgs/by-name/rt/rtlamr/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bemasher";
> +    repo = "rtlamr";
> +    rev = git_hash;
> +    sha256 = "sha256-r3dMCpNBCQsqSlFYYfOtVMMgPOagWks6PPWOn5PsLZs";
> +  };
> +  vendorHash = "sha256-uT6zfsWgIot0EMNqwtwJNFXN/WaAyOGfcYJjuyOXT4g=";

```suggestion
  pname = "rtlamr";
  version = "0.9.3-unstable-2023-08-13";

  src = fetchFromGitHub {
    owner = "bemasher";
    repo = "rtlamr";
    rev = "dcdddc5a6e7717a038e9346d0adcf9669e4f60b7";
    sha256 = "sha256-r3dMCpNBCQsqSlFYYfOtVMMgPOagWks6PPWOn5PsLZs";
  };

  vendorHash = "sha256-uT6zfsWgIot0EMNqwtwJNFXN/WaAyOGfcYJjuyOXT4g=";
```
