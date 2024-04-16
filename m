From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {copier,corallium,ctt}: make copier a package, add ctt and dependencies
Date: Tue, 16 Apr 2024 07:33:04 +0000
Message-ID: <295245.rc1566862442@nixpkgs.nixlore.dev>
In-Reply-To: <295245.rc1565976065@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev> <295245.rc1565976065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245#discussion_r1566862442
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1782,8 +1782,6 @@ with pkgs;
>  
>    fscan = callPackage ../tools/security/fscan { };
>  
> -  copier = callPackage ../tools/misc/copier { };

Thanks, done.
