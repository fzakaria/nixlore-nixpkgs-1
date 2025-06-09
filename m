From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 13:48:38 +0000
Message-ID: <415259.rc2135760553@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.5f09e16f001a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2135760553
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review-submitted.yml b/.github/workflows/review-submitted.yml
> @@ -0,0 +1,13 @@
> [...]
> +
> +permissions: {}
> +
> +jobs:
> +  trigger:
> +    runs-on: ubuntu-24.04-arm
> +    steps:
> +      - run: echo This is a no-op only used as a trigger for workflow_run.

Again, should we explain further in a comment?
