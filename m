From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Mon, 05 Feb 2024 14:12:21 +0000
Message-ID: <276695.rc1478319959@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1478300742@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1478300742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1478319959
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/extensions.nix b/pkgs/tools/admin/azure-cli/extensions.nix
> @@ -0,0 +1,982 @@
> [...]
> +    sha256 = "2557b2fe3fa2f951a2794ba967555ba54c2e93eb75538152f21ab2fb568fef16";
> +    description = "Microsoft Azure Command-Line Tools AzureStackHCI Extension";
> +  };
> +  baremetal-infrastructure = mkAzExtension rec {
> +    pname = "baremetal-infrastructure";
> +    version = "2.0.0";
> +    url = "https://github.com/Azure/azure-baremetalinfrastructure-cli-extension/releases/download/${version}/baremetal_infrastructure-2.0.0-py2.py3-none-any.whl";
> +    sha256 = "8672d29ce35b01141c2acfb9d2be5fedc78a9937d2abc9813e95ec061343264b";

Thanks for the notice, fixed it.
