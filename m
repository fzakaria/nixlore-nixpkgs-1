From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sat, 15 Feb 2025 16:11:46 +0000
Message-ID: <369312.c2660986866@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2660986866
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried doing this update and running nixpkgs-review locally, but I never got it to build just poco and its dependencies, could you perhaps share your workflow for running nixpkgs-review locally? Perhaps I'm missing something obvious.
> 
> I've tried `nixpkgs-review rev HEAD` (that built way too much) and `nixpkgs-review rev HEAD --package poco` (that only built poco, no dependent packages). Is there a different way to test local changes without creating a pr first that focuses better on just the packages changed by a pull request?

I just run `$ nixpkgs-review pr --no-shell --post-result --build-args '--max-jobs 1' 369312` and wait A Lot (I use a tiny wrapper around it to call it as `nr $pr`: https://github.com/trofi/home/blob/master/bin/nr).
