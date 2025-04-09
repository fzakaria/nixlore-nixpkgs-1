From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 10:28:30 +0000
Message-ID: <397290.c2789198427@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#issuecomment-2789198427
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you say in [#384708 (comment)](https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2788328726) it's a dilemma whether we should apply this fix 'surgically' to packages that are known to be affected, or to the 'global' `setuptools` package.
> 
> I think applying it 'surgically' in nixpkgs while discussing it for 'global' inclusion upstream might be a reasonable start.

Thanks! That sounds like a good approach to me—Would you like me open an upstream issue or PR to start the conversation?
