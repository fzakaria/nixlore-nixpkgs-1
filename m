From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:30:36 +0000
Message-ID: <300481.rc1545701457@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545701457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16218,6 +16225,8 @@ self: super: with self; {
>  
>    unstructured = callPackage ../development/python-modules/unstructured { };
>  
> +  unstructured-client = callPackage ../development/python-modules/unstructured-client { };

Should come after unstructured-api-tools
