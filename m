From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goreleaser: 2.2.0 -> 2.3.2
Date: Fri, 25 Oct 2024 14:14:51 +0000
Message-ID: <351063.rc1816769878@nixpkgs.nixlore.dev>
In-Reply-To: <351063.rc1816768998@nixpkgs.nixlore.dev>
References: <351063@nixpkgs.nixlore.dev> <351063.rc1816768998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351063#discussion_r1816769878
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8066,8 +8066,6 @@ with pkgs;
>  
>    gopro = callPackage ../tools/video/gopro { };
>  
> -  goreleaser = callPackage ../tools/misc/goreleaser { };
> -

ah, just noticed it moved to by-name
