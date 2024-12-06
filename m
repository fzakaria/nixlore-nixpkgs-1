From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: migrate to by-name & 19.1 -> 19.1.1
Date: Fri, 06 Dec 2024 01:45:32 +0000
Message-ID: <362268.rc1872455332@nixpkgs.nixlore.dev>
In-Reply-To: <362268.rc1872447064@nixpkgs.nixlore.dev>
References: <362268@nixpkgs.nixlore.dev> <362268.rc1872447064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362268#discussion_r1872455332
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -975,9 +975,9 @@ with pkgs;
>  
>    bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
>  
> -  davinci-resolve = callPackage ../applications/video/davinci-resolve { };
> +  davinci-resolve = callPackage ../by-name/da/davinci-resolve/package.nix { };

@pyrox0 Thanks, really appreciate the quick review!
