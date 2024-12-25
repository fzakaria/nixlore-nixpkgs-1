From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Wed, 25 Dec 2024 21:16:48 +0000
Message-ID: <365718.c2562001625@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2562001625
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ollama-rocm` is failing to build on `master`, so it's not necessarily a problem with this PR, but likely something caused by a breaking change or bug in a package dependency.
> 
> I'm currently running `git bisect` to see if I can figure out the cause, but due to the way `nixpkgs` has a lot of large merges (like with `staging` and `staging-next`), I've found it difficult to bisect to the exact original faulty commit in the past, which could happen again.

I'll also investigate, after family festivities end... I did notice the error and it looks like there may be some llvm dependencies we need to add for rocm.
