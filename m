From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Peigongdsd update kvmtool
Date: Sat, 15 Jun 2024 22:24:05 +0000
Message-ID: <319654.rc1641571045@nixpkgs.nixlore.dev>
In-Reply-To: <319654.rc1639710455@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev> <319654.rc1639710455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654#discussion_r1641571045
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -1,13 +1,13 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "kvmtool";
>    version = "unstable-2024-06-14";
>  
> -  src = fetchGit {
> -    url = "https://github.com/kvmtool/kvmtool.git";
> -    ref = "master";
> +  src = fetchgit {

It's still `fetchgit`. Please keep trying!
