From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itgmania: init at 0.9.0
Date: Sun, 24 Nov 2024 13:34:18 +0000
Message-ID: <355725.rc1855452022@nixpkgs.nixlore.dev>
In-Reply-To: <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
References: <355725@nixpkgs.nixlore.dev> <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355725#discussion_r1855452022
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-SAEYkAPNUjGNfNnHfwyOj65i2SpEX0ct/fREob5/6fI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    nasm

```suggestion
    nasm
    pkg-config
    copyDesktopItems
```
