From: "kvendingoldo" <kvendingoldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tenv: update description, homepage, add official maintainers
Date: Tue, 21 May 2024 17:23:20 +0000
Message-ID: <312885.rc1608687538@nixpkgs.nixlore.dev>
In-Reply-To: <312885.rc1606858001@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev> <312885.rc1606858001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885#discussion_r1608687538
X-GitHub-Login: kvendingoldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -38,9 +38,9 @@ buildGoModule rec {
>  
>    meta = {
>      changelog = "https://github.com/tofuutils/tenv/releases/tag/v${version}";
> -    description = "A version manager for OpenTofu, Terraform and Terragrunt written in Go";
> +    description = "OpenTofu, Terraform, Terragrunt and Atmos version manager, written in Go.";
>      homepage = "https://github.com/tofuutils/tenv";

Yes, good idea to change
