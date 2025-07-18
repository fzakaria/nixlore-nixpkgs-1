From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Fri, 18 Jul 2025 15:05:04 +0000
Message-ID: <425516.rc2216292816@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2216253970@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2216253970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2216292816
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -8,7 +8,8 @@ For new packages please briefly describe the package or provide a link to its ho
> 
>  ## Things done
> 
> -
> +

I find `(required)` super objectionable. We can't call something required, and then immediately say "oh but it's actually not required". I am in favor of a softening comment along those lines, though.
