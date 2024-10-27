From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{etcd3,limits}: fix build
Date: Sun, 27 Oct 2024 06:08:19 +0000
Message-ID: <351570.rc1817989479@nixpkgs.nixlore.dev>
In-Reply-To: <351570.rc1817989367@nixpkgs.nixlore.dev>
References: <351570@nixpkgs.nixlore.dev> <351570.rc1817989367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351570#discussion_r1817989479
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etcd3/default.nix b/pkgs/development/python-modules/etcd3/default.nix
> @@ -49,10 +58,10 @@ buildPythonPackage rec {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Python client for the etcd API v3";
>      homepage = "https://github.com/kragniz/python-etcd3";
> -    license = licenses.asl20;
> +    license = lib.licenses.asl20;
>      maintainers = [ ];

Sure
