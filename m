From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sat, 14 Jun 2025 21:43:30 +0000
Message-ID: <416808.rc2147344119@nixpkgs.nixlore.dev>
In-Reply-To: <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.patch.4d537009c6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147344119
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -6,12 +6,16 @@
>  name: "Label PR"
>  
>  on:
> +  schedule:
> +    - cron: '37 * * * *'

Explainer: <https://crontab.guru/#37_*_*_*_*>

I'm partial to minute [28](https://en.wikipedia.org/wiki/28_(number)) myself (it's perfect), but [37](https://en.wikipedia.org/wiki/37_(number)) will do in a pinch.
