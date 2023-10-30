From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Mon, 30 Oct 2023 20:50:39 +0000
Message-ID: <264442.rc1376785990@nixpkgs.nixlore.dev>
In-Reply-To: <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1376785990
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yate/default.nix b/pkgs/applications/misc/yate/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Yet another telephony engine";
> -    homepage = "http://yate.ro/";
> +    homepage = "https://yate.ro/";

Also fix the broken download yate.null.ro and switch src to archive.org

EDIT archive.org does not have the tarball, and Github does not have exact same sources, so maybe we should consider migrating to fetchFromGitHub in another PR: https://github.com/yatevoip/yate.
