From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Tue, 03 Dec 2024 22:23:00 +0000
Message-ID: <361494.rc1868441895@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1868162827@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1868162827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1868441895
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixpkgs-vet.yml b/.github/workflows/nixpkgs-vet.yml
> @@ -19,46 +19,34 @@ permissions: {}
>  # There is a feature request for suppressing notifications on concurrency-canceled runs: https://github.com/orgs/community/discussions/13015
>  
>  jobs:
> +  get-merge-commit:
> +    uses: ./.github/workflows/get-merge-commit.yml

I just found out about "Composite actions" though, which sound like a better fit now! https://docs.github.com/en/actions/sharing-automations/avoiding-duplication#key-differences-between-reusable-workflows-and-composite-actions
