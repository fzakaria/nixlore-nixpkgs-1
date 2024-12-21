From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 21 Dec 2024 12:16:19 +0000
Message-ID: <366046.rc1894614169@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1894611331@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1894611331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1894614169
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -217,6 +224,14 @@ jobs:
>        pull-requests: write
>        statuses: write
>      steps:
> +      # See ./codeowners-v2.yml, reuse the same App because we need the same permissions
> +      # Can't use the token received from permissions above, because it can't get enough permissions

The limit only applies per run, but I'm not sure. And codeowners is another actions run.
