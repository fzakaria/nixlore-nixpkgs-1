From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] azure-cli: 2.68.0 -> 2.69.0
Date: Tue, 11 Feb 2025 09:40:29 +0000
Message-ID: <381115.rc1950519587@nixpkgs.nixlore.dev>
In-Reply-To: <381115.patch.fd4b29eac604@nixpkgs.nixlore.dev>
References: <381115@nixpkgs.nixlore.dev> <381115.patch.fd4b29eac604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381115#discussion_r1950519587
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -175,7 +175,6 @@ py.pkgs.toPythonApplication (
>          azure-mgmt-iothub
>          azure-mgmt-iothubprovisioningservices
>          azure-mgmt-keyvault
> -        azure-mgmt-kusto

see https://github.com/Azure/azure-cli/commit/5ac851b273cae370d80b1bc4447d2cbc27b23474
