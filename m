From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 20:48:20 +0000
Message-ID: <418496.rc2160149001@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2160149001
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -20,3 +20,31 @@ Arguments:
> [...]
> +  - Deprecated: All other branches, not matched by channel/development.
> +  - Pull Requests are optional.
> +  - Short-lived, force push allowed, deleted after merge.
> +
> +Some branches also have a version component, which is either `unstable` or `YY.MM`.
> +
> +`ci/supportedBranches.js` is a script used by CI to classify the base and head branches of a Pull Request.
> +This classification will then be used to skip certain jobs.

Should this paragraph mention that the script includes basic test cases, that are printed when run locally?
