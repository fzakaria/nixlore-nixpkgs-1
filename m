From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advcpmv: new package
Date: Thu, 07 Dec 2023 02:51:45 +0000
Message-ID: <272535.rc1418248190@nixpkgs.nixlore.dev>
In-Reply-To: <272535.rc1418124125@nixpkgs.nixlore.dev>
References: <272535@nixpkgs.nixlore.dev> <272535.rc1418124125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272535#discussion_r1418248190
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7259,6 +7259,46 @@ with pkgs;
>  
>    cpcfs = callPackage ../tools/filesystems/cpcfs { };
>  
> +  advcpmv = let

To be honest I can't think on a better way to write it.
It is not a `callPackage`-able expression, but a mere overriding of an existing one. 
So I can't imagine how to make it `callPackage`-able.

I could write this in a file and `import` it. But why? It would equally not be callPackage-able.
