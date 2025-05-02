From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 04:52:46 +0000
Message-ID: <329496.rc2071093235@nixpkgs.nixlore.dev>
In-Reply-To: <329496.r2811098293@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.r2811098293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2071093235
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs.nix b/nixos/tests/lemurs.nix
> @@ -0,0 +1,45 @@
> +import ./make-test-python.nix (
> +  {
> +    pkgs,

nit, continued:
```suggestion
    lib,
```
