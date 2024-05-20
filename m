From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tenv: update description, homepage, add official maintainers
Date: Mon, 20 May 2024 13:29:10 +0000
Message-ID: <312885.rc1606783061@nixpkgs.nixlore.dev>
In-Reply-To: <312885.patch.ce7af5f4b48f@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev> <312885.patch.ce7af5f4b48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885#discussion_r1606783061
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -38,9 +38,9 @@ buildGoModule rec {
> [...]
>    meta = {
>      changelog = "https://github.com/tofuutils/tenv/releases/tag/v${version}";
> -    description = "A version manager for OpenTofu, Terraform and Terragrunt written in Go";
> +    description = "OpenTofu, Terraform, Terragrunt and Atmos version manager, written in Go.";
>      homepage = "https://github.com/tofuutils/tenv";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ rmgpinto ];
> +    maintainers = with lib.maintainers; [ rmgpinto nmishin kvendingoldo ];

Why do we need to add two people here at once?
