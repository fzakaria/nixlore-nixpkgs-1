From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.136.5 -> 0.138.0
Date: Thu, 14 Nov 2024 16:59:44 +0000
Message-ID: <355783.rc1842592709@nixpkgs.nixlore.dev>
In-Reply-To: <355783.patch.75152b5d47b5@nixpkgs.nixlore.dev>
References: <355783@nixpkgs.nixlore.dev> <355783.patch.75152b5d47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355783#discussion_r1842592709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -12,22 +12,25 @@
> [...]
>    doCheck = false;
>  
>    proxyVendor = true;
>  
> -  tags = [ "extended" ];
> +  tags = [
> +    "extended"
> +    "withdeploy"

Why this change?
