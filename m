From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-01-06
Date: Tue, 14 Jan 2025 01:12:38 +0000
Message-ID: <371501.c2588546894@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501#issuecomment-2588546894
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've tried building my home-manager with commit [e022056](https://github.com/NixOS/nixpkgs/commit/e0220561a9ede80dfdd4ac64f1bad63fd106e90d) config on darwin-aarch64
> 
> The build process received signal 9 (SIGKILL), so the machine probably ran out of memory.
> 
> Update: builds fine for me on aarch64-darwin.

Good to know, though a bit surprising. I thought 32GB are enough for everybody...

In any case, I think you're right. I also managed to build it successfully yesterday. It seems like it even builds at the same commit e022056 now.
