From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 2.3 -> 2.4
Date: Mon, 15 Jan 2024 11:10:04 +0000
Message-ID: <274590.rc1452242418@nixpkgs.nixlore.dev>
In-Reply-To: <274590.patch.b28ae18dd01e@nixpkgs.nixlore.dev>
References: <274590@nixpkgs.nixlore.dev> <274590.patch.b28ae18dd01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274590#discussion_r1452242418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
> @@ -33,6 +31,7 @@ python3.pkgs.buildPythonApplication rec {
>      cryptography
>  
>      setuptools # needs pkg_resources

https://github.com/saimn/sigal/commit/b45d018cead4238750aa11a84cedc3fd4c8450c7
