From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Wed, 19 Feb 2025 20:48:42 +0000
Message-ID: <380294.rc1962353305@nixpkgs.nixlore.dev>
In-Reply-To: <380294.patch.40f194271e81@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev> <380294.patch.40f194271e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#discussion_r1962353305
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage {
>      "--skip=priority_tests::test_get_recent_commit_times_empty_repo"
>      "--skip=priority_tests::test_get_recent_commit_times_with_git"
>      "--skip=priority_tests::test_get_recent_commit_times_git_failure"
> +    "--skip=lib_tests::test_serialize_repo_sort_order"

Do you know why this test fails?
