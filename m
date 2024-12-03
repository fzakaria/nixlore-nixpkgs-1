From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Tue, 03 Dec 2024 19:18:42 +0000
Message-ID: <361494.rc1868267951@nixpkgs.nixlore.dev>
In-Reply-To: <361494.rc1868162827@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.rc1868162827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1868267951
X-GitHub-Login: JohnRTitor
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

Well we are doing it in the get-merge-commit workflow. https://github.com/JohnRTitor/nixpkgs/blob/d3446ef3d7072be54facc926568a02830c484823/.github/workflows/get-merge-commit.yml#L16 

It works if I just drop https://github.com/NixOS/nixpkgs/pull/361494/commits/d3446ef3d7072be54facc926568a02830c484823
