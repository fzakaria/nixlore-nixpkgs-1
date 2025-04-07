From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Mon, 07 Apr 2025 17:19:11 +0000
Message-ID: <335605.c2784056840@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2784056840
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to fix this, let's see if upstream has an idea locaal-ai/obs-backgroundremoval#598

@Zahrun, you got a reply upstream:

> Looks like this is normal for CMAKE in [FindCUDA](https://cmake.org/cmake/help/latest/module/FindCUDA.html)
> 
> You might be able to fix this by putting `CUDA_BIN_PATH` in your shell's profile.
