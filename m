From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Thu, 27 Mar 2025 08:32:06 +0000
Message-ID: <393363.c2757179974@nixpkgs.nixlore.dev>
In-Reply-To: <393363@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#issuecomment-2757179974
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following occurs on HEAD of this PR.
> 
> ```
> ❯ cat test.icl
> ───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
>        │ File: test.icl
> ───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
>    1   │ module test
>    2   │
>    3   │ Start = "Hello, World!"
> ───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
> 
> ❯ ./result/bin/clm test -o test.out
> Linking test
> Linker exited abnormally
> 
> ❯ ./test.out
> ./test.out: command not found
> ```
> 
> Can you @bmrips try this as well?

I get the same error. I'll ask John for help with debugging.
