From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Mon, 12 Feb 2024 16:33:18 +0000
Message-ID: <276695.rc1486456154@nixpkgs.nixlore.dev>
In-Reply-To: <276695.patch.4efe7f93607f@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.patch.4efe7f93607f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1486456154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3413,6 +3413,8 @@ with pkgs;
>  
>    azure-cli = callPackage ../tools/admin/azure-cli { };
>  
> +  azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;

Are we calling callPackages for the extensions?
