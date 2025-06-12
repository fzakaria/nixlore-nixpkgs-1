From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocsp-server: 0.4.1 -> 0.6.0
Date: Thu, 12 Jun 2025 16:01:08 +0000
Message-ID: <416092.rc2143132994@nixpkgs.nixlore.dev>
In-Reply-To: <416092.patch.510b526f3ca5@nixpkgs.nixlore.dev>
References: <416092@nixpkgs.nixlore.dev> <416092.patch.510b526f3ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416092#discussion_r2143132994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocsp-server/package.nix b/pkgs/by-name/oc/ocsp-server/package.nix
> @@ -15,26 +16,32 @@
> [...]
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-RFrm2dtjJ2VvOg8ee54ps8MuWgsV0kd9rhpzOFTem2k=";
> +  cargoHash = "sha256-qaDnMbAQA5c8Nim28HAN9QB1cxfBRaFAy8xh41Iekds=";
> +
> +  checkFlags = [
> +    "--skip=test::checkconfig"

Can you add a comment explaining why we need to skip this test please?
