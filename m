From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: init at version 0.12
Date: Thu, 16 Nov 2023 14:11:29 +0000
Message-ID: <264835.rc1395754480@nixpkgs.nixlore.dev>
In-Reply-To: <264835.rc1395522951@nixpkgs.nixlore.dev>
References: <264835@nixpkgs.nixlore.dev> <264835.rc1395522951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264835#discussion_r1395754480
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6362,6 +6362,8 @@ self: super: with self; {
>      inherit (pkgs) fuse;
>    };
>  
> +  llm = callPackage ../development/python-modules/llm { };

@SuperSandro2000  it is used mainly as a `cli`, [but it can be used as a library as well](https://llm.datasette.io/en/stable/python-api.html) (I plan to use it that way soon).
