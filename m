From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 10:42:58 +0000
Message-ID: <417957.rc2156701332@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.09ddb1a8a0f9@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.09ddb1a8a0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156701332
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -2,6 +2,13 @@ name: Lint
> [...]
>    workflow_call:
> +    inputs:
> +      mergedSha:
> +        required: true
> +        type: string
> +      targetSha:
> +        required: true
> +        type: string

Although, I can see having the same inputs documented with the same descriptions across multiple files becoming hard to maintain. So I guess that's why you didn't.
