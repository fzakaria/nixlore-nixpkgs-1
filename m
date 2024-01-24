From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Wed, 24 Jan 2024 09:13:49 +0000
Message-ID: <276695.rc1464569433@nixpkgs.nixlore.dev>
In-Reply-To: <276695.patch.4efe7f93607f@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.patch.4efe7f93607f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1464569433
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3440,6 +3440,8 @@ with pkgs;
>  
>    azure-cli = callPackage ../tools/admin/azure-cli { };
>  
> +  azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;

Shouldn't it use `pkgs/by-name` now ?
