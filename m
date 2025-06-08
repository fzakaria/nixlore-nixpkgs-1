From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sun, 08 Jun 2025 14:56:05 +0000
Message-ID: <414593.rc2134729292@nixpkgs.nixlore.dev>
In-Reply-To: <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev> <414593.patch.2c8348cc4abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#discussion_r2134729292
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "1.7";
>  
>    src = fetchurl {
> -    url = "https://github.com/fwupd/fwupd-efi/releases/download/${version}/fwupd-efi-${version}.tar.xz";
> -    hash = "sha256-r9CAWirQgafK/y71vABM46AUe1OAFejsqWY0FxaxJg4=";
> +    url = "https://github.com/fwupd/fwupd-efi/archive/refs/tags/${finalAttrs.version}.tar.gz";
> +    hash = "sha256-ltT8RUZxWbJmTOhu59UDDiZf201KTXdAgGVNL1sVYf8=";
>    };

I think this is equivalent with `fetchFromGitHub`, please use it instead
