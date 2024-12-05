From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-relay: fix msrest dependency
Date: Thu, 05 Dec 2024 19:26:32 +0000
Message-ID: <362152.rc1871965158@nixpkgs.nixlore.dev>
In-Reply-To: <362152.patch.f63243de45c1@nixpkgs.nixlore.dev>
References: <362152@nixpkgs.nixlore.dev> <362152.patch.f63243de45c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362152#discussion_r1871965158
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-relay/default.nix b/pkgs/development/python-modules/azure-mgmt-relay/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    dependencies = [
> -    msrestazure
> +    msrest
>      azure-common
>      azure-mgmt-core
>      azure-mgmt-nspkg

No longer needed, see https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-relay_1.1.0/sdk/relay/azure-mgmt-relay/setup.py#L86
