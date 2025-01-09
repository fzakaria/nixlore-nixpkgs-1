From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Thu, 09 Jan 2025 00:19:07 +0000
Message-ID: <370074.rc1908008591@nixpkgs.nixlore.dev>
In-Reply-To: <370074.rc1901414725@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.rc1901414725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1908008591
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -30,6 +32,15 @@ buildPythonPackage rec {
> [...]
>      ldap3
> +    pythonPackages.sdnotify
> +  ];
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "sdnotify.diff";
> +      url = "https://github.com/eliasp/automx2/commit/32a6e038225716fd30c939d90973ef7e8aa7f5bd.diff";

Obsolete. See 8e5e7e2202e4bc992f4d3e02c549a94d2a26b588
