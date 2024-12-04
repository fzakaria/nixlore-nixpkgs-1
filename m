From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 06:58:53 +0000
Message-ID: <361494.rc1868814983@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1868162827@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1868162827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1868814983
X-GitHub-Login: azuwis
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

Composite actions does not need a separate repo, I use them in both in-repo and out-of-repo.

In-repo example https://github.com/azuwis/nix-config/blob/dd9650cce55ca08d1304fb49e850a4ddaeb42f8d/.github/workflows/package.yml#L53

We can totally put them in the `ci/` dir.
