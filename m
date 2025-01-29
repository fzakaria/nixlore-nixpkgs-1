From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.15.0 -> 2.16.0
Date: Wed, 29 Jan 2025 19:15:20 +0000
Message-ID: <375309.c2622617400@nixpkgs.nixlore.dev>
In-Reply-To: <375309@nixpkgs.nixlore.dev>
References: <375309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375309#issuecomment-2622617400
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, I get the same failure on unmerged head as well (should match original submission?):
> 
> ```
> $ nix build --no-link github:NixOS/nixpkgs/pull/375309/head#fontconfig -L
> ...
> fontconfig> FAIL: check-whitespace-in-args
> fontconfig> ==============================
> fontconfig> ./check-whitespace-in-args: line 6: ../doc/check-whitespace-in-args.py: cannot execute: required file not found
> fontconfig> FAIL check-whitespace-in-args (exit status: 127)
> ```

I got same error, I'll try to fix it
