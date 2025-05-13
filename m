From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 22:27:26 +0000
Message-ID: <406825.rc2087719339@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087542828@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087542828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087719339
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -19,6 +19,42 @@ jobs:
>    get-merge-commit:
>      uses: ./.github/workflows/get-merge-commit.yml
>  
> +  release-checks:

Non-release-checks eval is gone now.
