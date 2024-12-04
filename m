From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 19:11:36 +0000
Message-ID: <361494.rc1870146254@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1869949503@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1869949503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870146254
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -0,0 +1,35 @@
> [...]
> +
> +outputs:
> +  mergedSha:
> +    description: "The merge commit SHA"
> +    value: ${{ steps.merged-sha-generator.outputs.mergedSha }}
> +
> +runs:
> +  using: "composite"

Sending this for review, but looks like GitHub is having some issues with CI.
