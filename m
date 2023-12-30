From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 2.2.2 -> 2.2.3
Date: Sat, 30 Dec 2023 18:04:21 +0000
Message-ID: <277696.rc1438672161@nixpkgs.nixlore.dev>
In-Reply-To: <277696.rc1438609389@nixpkgs.nixlore.dev>
References: <277696@nixpkgs.nixlore.dev> <277696.rc1438609389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277696#discussion_r1438672161
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -4,16 +4,16 @@
> [...]
> +    hash = "sha256-xvnshGDQ69yXZ5BnEYAhoJOXG0uZ0lZRnp/rdnmNAkE=";
>    };
>  
> -  vendorHash = "sha256-ErU1yEtSuMVkoJv9hyaE4OZS5o7GxuleoK0Q9BI2skw=";
> +  vendorHash = "sha256-zjj5MhCVQbsLwZs7LcGhozXGmfzFrDipNsEswiseMYI=";
>    proxyVendor = true;
>  
>    ldflags = [

> The `hysteria version` output does not seem to provide the right version.
> 
> IMHO, maybe we might need check again `-X main.appVersion=${version}` and probably replace it with `-X cmd.appVersion`.

Thanks!
