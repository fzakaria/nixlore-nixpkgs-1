From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: refactor structuredAttrs support
Date: Tue, 10 Sep 2024 19:47:23 +0000
Message-ID: <340858.c2341885829@nixpkgs.nixlore.dev>
In-Reply-To: <340858@nixpkgs.nixlore.dev>
References: <340858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340858#issuecomment-2341885829
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've noticed a lot of PRs targeting staging recently dealing with various aspects of support for `__structuredAttrs` -- is there a tracking issue for better support I can use to look at recent changes? For example, I'm not familiar with the function being used in this PR, `concatTo`.
> 
> There is no tracking issue, the discussion around this all happened in #318614.

I updated an old tracking issue: https://github.com/NixOS/nixpkgs/issues/205690. If you do additional PRs, would you mind referencing it? Makes it easier to track related work (which will come in handy when I eventually need to update or troubleshoot the setup hooks the CUDA ecosystem uses).
