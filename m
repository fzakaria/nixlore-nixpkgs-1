From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yajl: unstable-2022-04-20 -> 2.1.0-unstable-2024-02-01
Date: Sun, 25 Feb 2024 13:14:49 +0000
Message-ID: <285585.rc1501819263@nixpkgs.nixlore.dev>
In-Reply-To: <285585.rc1501817082@nixpkgs.nixlore.dev>
References: <285585@nixpkgs.nixlore.dev> <285585.rc1501817082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285585#discussion_r1501819263
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -2,20 +2,15 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "yajl";
> -  version = "unstable-2022-04-20";
> +  version = "unstable-2024-02-01";

Just looked it up in the contribution manual and it looks like this was changed:

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

I'll amend the version.
