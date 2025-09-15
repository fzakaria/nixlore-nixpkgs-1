From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Mon, 15 Sep 2025 18:12:20 +0000
Message-ID: <335605.c3293370574@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-3293370574
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cudnnSupport = true;
> 
> Small tangent: is this `cudnnSupport` option still a thing? Search doesn't return any result in the current codebase:
> 
> https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20cudnnSupport&type=code

I think it must have been merged with `cudaSupport` at some point.
