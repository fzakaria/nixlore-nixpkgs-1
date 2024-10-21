From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Mon, 21 Oct 2024 10:08:36 +0000
Message-ID: <350201.rc1808478730@nixpkgs.nixlore.dev>
In-Reply-To: <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1808478730
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -1,12 +1,11 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  stdenv,
> +  clangStdenv,

probably better to do this override in all-packages.nix https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
