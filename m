From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Thu, 16 May 2024 11:35:06 +0000
Message-ID: <311928.rc1603180738@nixpkgs.nixlore.dev>
In-Reply-To: <311928.rc1601944358@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.rc1601944358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1603180738
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3925,6 +3925,10 @@ with pkgs;
>  
>    lesspass-cli = callPackage ../tools/security/lesspass-cli { };
>  
> +  lessSecure = callPackage ../by-name/le/less/package.nix {

Stale, since this PR no longer introduces `pkgs.lessSecure`.
