From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:46:03 +0000
Message-ID: <425449.rc2208511180@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208409426@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208409426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208511180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/run b/ci/github-script/run
> @@ -33,18 +35,7 @@ async function run(action, owner, repo, pull_number, dry) {
> [...]
> -        info: console.log,
> -        notice: console.log,
> -        setFailed(msg) {
> -          console.error(msg)
> -          process.exitCode = 1
> -        },
> -      },
> +      core,

Correct, I only stub them when they are needed. So far, it worked fine.
