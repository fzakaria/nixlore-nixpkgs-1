From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tenv: update description, homepage, add official maintainers
Date: Mon, 20 May 2024 14:28:56 +0000
Message-ID: <312885.rc1606857181@nixpkgs.nixlore.dev>
In-Reply-To: <312885.rc1606782640@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev> <312885.rc1606782640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885#discussion_r1606857181
X-GitHub-Login: Aleksanaa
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

It's fine, but the final period should be removed, see https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
