From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 16:43:17 +0000
Message-ID: <300481.rc1545733795@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545733795
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16225,8 +16225,6 @@ self: super: with self; {
>  
>    unstructured = callPackage ../development/python-modules/unstructured { };
>  
> -  unstructured-client = callPackage ../development/python-modules/unstructured-client { };

This is in the wrong commit.
