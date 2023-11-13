From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: use makeScopeWithSplicing
Date: Mon, 13 Nov 2023 09:37:28 +0000
Message-ID: <265524.c1807781421@nixpkgs.nixlore.dev>
In-Reply-To: <265524@nixpkgs.nixlore.dev>
References: <265524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265524#issuecomment-1807781421
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > master is in staging https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml
> 
> Yeah but since I'm stuck on staging every rebase is a mass-rebuild. So I don't rebase often.
> 
> Once staging (and the commits on staging that I currently need) merges back to master I can resume my usual rebase-every-few-days.
> 
> We've been in "staging will merge back to master in the next day or two" for like a week now. The merge always seems to be a day or two away, so I just keep waiting for it.

👍 

The reason -next hasn't been merged is because the build farm is starved of aarch64-linux and there was a necessary darwin fix merged from staging to -next.

The staging and infrastructure rooms on matrix have relevant discussions
