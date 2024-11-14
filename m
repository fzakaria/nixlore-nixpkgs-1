From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.136.5 -> 0.138.0
Date: Thu, 14 Nov 2024 17:02:52 +0000
Message-ID: <355783.rc1842597321@nixpkgs.nixlore.dev>
In-Reply-To: <355783.rc1842592709@nixpkgs.nixlore.dev>
References: <355783@nixpkgs.nixlore.dev> <355783.rc1842592709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355783#discussion_r1842597321
X-GitHub-Login: ghost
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

Hugo v0.137 put `hugo deploy` behind that build tag, so I added it in case anyone is using that feature nowadays.
