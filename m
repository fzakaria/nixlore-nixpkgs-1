From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Wed, 24 Jan 2024 10:52:18 +0000
Message-ID: <276695.rc1464729718@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1464568708@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1464568708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1464729718
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -30,6 +30,10 @@ let
>  
>          sourceRoot = "${src.name}/src/azure-cli-core";
>  
> +        patches = [
> +          ./0001-optional-immutable-configuration-dir.patch

The patch itself contains a detailed description of what is changed. I've added a comment why we need the patch and about the upstream situation.
