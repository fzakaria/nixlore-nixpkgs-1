From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.2.7 -> 0.2.8
Date: Wed, 24 Jul 2024 06:25:46 +0000
Message-ID: <329353.rc1689205027@nixpkgs.nixlore.dev>
In-Reply-To: <329353.rc1689050207@nixpkgs.nixlore.dev>
References: <329353@nixpkgs.nixlore.dev> <329353.rc1689050207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329353#discussion_r1689205027
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -144,3 +144,8 @@ ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
>  
>  # mangal: format with nixfmt-rfc-style #328284
>  3bb5e993cac3a6e1c3056d2bc9bf43eb2c7a5951
> +
> +# ollama: format with nixfmt-rfc-style and minor changes (#329353)
> +7586e9c84427b4d5bb2063daf07b553fcc1a4853
> +dc45fb5f8a070722a9cd46ebf6c67b21dccffb6f
> +d88e82cf68eb021aba5cc91c0356664877693862

I think having a separate commit with just the reformatting was better. Though I can see why you would consider the small changes to be related to formatting since they are semantically equivalent, naming the commit `reformat with nixfmt-rfc-style` but adding other changes seems potentially confusing.

Not a big deal either way, though.
