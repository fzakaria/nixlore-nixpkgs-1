From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Mon, 11 Nov 2024 11:14:32 +0000
Message-ID: <352579.rc1836509205@nixpkgs.nixlore.dev>
In-Reply-To: <352579.rc1836477767@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev> <352579.rc1836477767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1836509205
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
> @@ -15,11 +16,26 @@ buildGoModule rec {
> [...]
> +  vendorHash = "sha256-32MDPl+8lfUqyhG0rjZhpGMJzgIvb2E0xOTQ6wDKJto=";
> +
> +  deleteVendor = true;
>  
> -  vendorHash = null;
> +  patches = [
> +    # add go module
> +    (fetchpatch {

@Aleksanaa What do you mean? Add pr's url to here?
