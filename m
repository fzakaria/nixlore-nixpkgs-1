From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: 2.0.0 -> 2.0.10
Date: Wed, 31 Jan 2024 14:53:21 +0000
Message-ID: <285285.rc1472943902@nixpkgs.nixlore.dev>
In-Reply-To: <285285.patch.509b6f255332@nixpkgs.nixlore.dev>
References: <285285@nixpkgs.nixlore.dev> <285285.patch.509b6f255332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285285#discussion_r1472943902
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -15,11 +15,11 @@
> [...]
>    pname = "ticktick";
> -  version = "2.0.0";
> +  version = "2.0.10";
>  
>    src = fetchurl {
>      url = "https://d2atcrkye2ik4e.cloudfront.net/download/linux/linux_deb_x64/${finalAttrs.pname}-${finalAttrs.version}-amd64.deb";
> -    hash = "sha256-LOllYdte+Y+pbjXI2zOQrwptmUo4Ck6OyYoEX6suY08=";
> +    sha256 = "0h87nylmyy8786x8dw3731hml8sml9nk49qwzpx7bq399pnjfa62";

Please keep the existing hash format. The easiest way to do this is set `hash = "";`, then rebuild to get the actual hash.
