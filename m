From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Fri, 15 Nov 2024 10:44:25 +0000
Message-ID: <356023.rc1843576406@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1843244741@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1843244741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1843576406
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,53 @@
> +name: Eval
> +
> +on: pull_request_target

A problem with `pull_request` is that it requires committers to approve the workflow for new users, which I think is also the reason all our other workflows don't use it. I can't see a reason why this one should be different.
