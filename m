From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 10:40:49 +0000
Message-ID: <417957.rc2156698160@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.9927d758e798@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.9927d758e798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156698160
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -2,6 +2,16 @@ name: Eval
> [...]
> +        required: true
> +        type: string
> +      targetSha:
> +        required: true
> +        type: string
> +      systems:
> +        required: true
> +        type: string

I find `inputs.*description` helpful to encourage self-documenting code, even if for `workflow_call` it's unlikely those descriptions will ever be printed anywhere.
