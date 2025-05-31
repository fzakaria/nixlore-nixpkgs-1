From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: cancel running jobs on pull request updates
Date: Sat, 31 May 2025 13:36:15 +0000
Message-ID: <412608.rc2117854240@nixpkgs.nixlore.dev>
In-Reply-To: <412608.patch.6d4b1f8e3096@nixpkgs.nixlore.dev>
References: <412608@nixpkgs.nixlore.dev> <412608.patch.6d4b1f8e3096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412608#discussion_r2117854240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviewers.yml b/.github/workflows/reviewers.yml
> @@ -10,6 +10,15 @@ on:
>    pull_request_target:
>      types: [ready_for_review]
>    workflow_call:
> +    inputs:
> +      caller:

Was the caller already being passed through?
