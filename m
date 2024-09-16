From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Mon, 16 Sep 2024 16:19:41 +0000
Message-ID: <328352.rc1761458113@nixpkgs.nixlore.dev>
In-Reply-To: <328352.rc1760355181@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.rc1760355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1761458113
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +
> +let
> +  pname = "msecli";
> +  version = "10.01.012024.00";
> +
> +  src = fetchurl {
> +    url = "https://www.micron.com/content/dam/micron/global/public/products/software/storage-executive-software/msecli/msecli-linux.run";

if possible, please also communicate with the upstream about making reproducible urls :)
