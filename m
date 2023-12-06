From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advcpmv: new package
Date: Wed, 06 Dec 2023 23:46:53 +0000
Message-ID: <272535.rc1418124125@nixpkgs.nixlore.dev>
In-Reply-To: <272535@nixpkgs.nixlore.dev>
References: <272535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272535#discussion_r1418124125
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7259,6 +7259,46 @@ with pkgs;
>  
>    cpcfs = callPackage ../tools/filesystems/cpcfs { };
>  
> +  advcpmv = let

Putting it in `top-level/all-packages.nix` seems weird to me. Does this package not warrant it's own file? Is there a good reason to put it in top-level?
