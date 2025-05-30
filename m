From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Fri, 30 May 2025 19:54:39 +0000
Message-ID: <411160.rc2116550848@nixpkgs.nixlore.dev>
In-Reply-To: <411160.r2882365434@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev> <411160.r2882365434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#discussion_r2116550848
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,92 @@
> +name: Reviews

Should we have a comment summarising the purpose of the workflow?

> This workflow will request reviews from the respective owners and maintainers of each package listed in the PR's most recent `eval` comparison artifact.

Maybe my wording is slightly off, as I guess it isn't exclusive to _"package"_ owners, but any owned region of nixpkgs?
