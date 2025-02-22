From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Sat, 22 Feb 2025 15:49:45 +0000
Message-ID: <380294.rc1966541770@nixpkgs.nixlore.dev>
In-Reply-To: <380294.rc1962353305@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev> <380294.rc1962353305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#discussion_r1966541770
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage {
>      "--skip=priority_tests::test_get_recent_commit_times_empty_repo"
>      "--skip=priority_tests::test_get_recent_commit_times_with_git"
>      "--skip=priority_tests::test_get_recent_commit_times_git_failure"
> +    "--skip=lib_tests::test_serialize_repo_sort_order"

I couldn't replicate the failing test. That test passes when I build it without the skip.

Also, there is an open issue on yek https://github.com/bodo-run/yek/issues/100 about the same test.
