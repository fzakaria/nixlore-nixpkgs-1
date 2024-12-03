From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Tue, 03 Dec 2024 17:48:00 +0000
Message-ID: <361494.rc1868162827@nixpkgs.nixlore.dev>
In-Reply-To: <361494.patch.52acf63da445@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.patch.52acf63da445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1868162827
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

Do we need a separate job for this? It seems like this can just be a separate step in the first job instead. This way we wouldn't spam the list of CI checks with many of these
