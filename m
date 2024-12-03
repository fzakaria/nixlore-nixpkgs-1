From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Tue, 03 Dec 2024 22:21:43 +0000
Message-ID: <361494.rc1868440840@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1868162827@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1868162827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1868440840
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

On Matrix (since there were problems with GitHub) @JohnRTitor shared [this](https://docs.github.com/en/actions/sharing-automations/reusing-workflows#calling-a-reusable-workflow):

> Unlike when you are using actions within a workflow, you call reusable workflows directly within a job, and not from within job steps.
