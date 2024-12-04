From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 17:00:41 +0000
Message-ID: <361494.rc1869949503@nixpkgs.nixlore.dev>
In-Reply-To: <361494@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1869949503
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

I am not sure what I am doing wrong here. Tried my best to follow: https://github.com/storacha/add-to-web3/blob/main/action.yml

which gives an output as well.

https://github.com/JohnRTitor/nixpkgs/actions/runs/12164535023/job/33926420934?pr=2 currently does not run at all.
