From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 21:08:39 +0000
Message-ID: <407465.rc2094209979@nixpkgs.nixlore.dev>
In-Reply-To: <407465.rc2094208962@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev> <407465.rc2094208962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#discussion_r2094209979
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -154,9 +154,12 @@ jobs:
>              --arg beforeResultDir ./targetResult \
>              --arg afterResultDir "$(realpath prResult)" \
>              --arg touchedFilesJson ./touched-files.json \
> +            --arg githubAuthorId "$AUTHOR_ID" \

Ugh, I could have sworn I changed that in the workflow once I realized it was incorrect... I tested it otherwise, promise. :)
