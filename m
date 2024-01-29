From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Mon, 29 Jan 2024 03:29:19 +0000
Message-ID: <283915.c1913900710@nixpkgs.nixlore.dev>
In-Reply-To: <283915@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#issuecomment-1913900710
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would just do
> 
> ```
> passthru.tests = {
>   inherit (python3Packages) levenshtein;
> };
> ```

I am okay with either. I have simply reverted the last commit and now the code is equivalent to the suggestion here, albeit less idiomatic.
