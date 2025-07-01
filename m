From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 11:17:40 +0000
Message-ID: <421104.rc2177307384@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177307384
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -151,21 +156,21 @@ Please enable sandboxing **before** building the package by adding the following
> [...]
>  #### Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
>  
> -Packages with automated tests are much more likely to be merged in a timely fashion because it doesn’t require as much manual testing by the maintainer to verify the functionality of the package.
> -If there are existing tests for the package, they should be run to verify your changes do not break the tests.
> -Tests can only be run on Linux.
> +Packages with automated tests are likely merged quicker, because they don’t require as much manual testing.
> +If there are existing tests for the package, they should be run.
> +Tests can mostly be only run on Linux.

Since this is talking about NixOS tests, rather than package tests or checkPhase tests, I believe "only" is correct (unless you count emulating linux).

However, this is only indicated by the section header; other than this line the entire section could really apply to tests more generally.

For now, we could say:

> NixOS tests can only be run on linux.

However, this highlights that the section could probably be refactored to be about testing more generally.
