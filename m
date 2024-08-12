From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: init at 0.18.0
Date: Mon, 12 Aug 2024 15:04:02 +0000
Message-ID: <334134.rc1713955067@nixpkgs.nixlore.dev>
In-Reply-To: <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
References: <334134@nixpkgs.nixlore.dev> <334134.patch.dfd7c6738445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334134#discussion_r1713955067
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9141,6 +9141,8 @@ self: super: with self; {
>  
>    nltk = callPackage ../development/python-modules/nltk { };
>  
> +  textblob = callPackage ../development/python-modules/textblob { };

This file should be sorted alphabetically.
