From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.39.4 -> 2.40.4
Date: Fri, 24 Jan 2025 07:51:34 +0000
Message-ID: <376007.rc1928275543@nixpkgs.nixlore.dev>
In-Reply-To: <376007.patch.096c222d82a4@nixpkgs.nixlore.dev>
References: <376007@nixpkgs.nixlore.dev> <376007.patch.096c222d82a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376007#discussion_r1928275543
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -15,32 +14,32 @@
> [...]
>    patches = [
>      ./rtcwake-search-PATH-for-shutdown.patch
> -
>      (fetchpatch {
> -      name = "basename.patch";
> -      url = "https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/patch/?id=77454e58d58f904cfdc02d3ca5bb65f1bd8739fc";
> -      hash = "sha256-ELWC4bYN3rvn9XIN0XgCo55pXNfS2VpbZWuwzRLfO/0=";
> +      url = "https://github.com/util-linux/util-linux/commit/e47c6f751a7ef87640c61316ada774e8e9cc6b07.patch";

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

Please vendor the patch, as it could disappear at any time following a rebase and GitHub garbage collection.
