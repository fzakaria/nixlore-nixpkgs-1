From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 19:19:47 +0000
Message-ID: <330048.c2369166285@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369166285
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Applying patches that have no effort to upstream behind them means that we will be stuck with them forever, making it more and more difficult to update packages as they accumulate.
> 
> I understand that, I just didn't know if it would or wouldn't be accepted.

Yes — it's too early to decide to unilaterally patch in Nixpkgs, because we haven't yet ruled out the possibility of fixing it upstream.

> I can understand that it is frustrating but this is why we have PR's and why we have people reviewing. Not everyone knows everything or is familiar with each ecosystem in nixpkg so people who are familiar with that stuff should be reviewing PR's.

I didn't realise at first (since I was only just requested for review) that this PR has been open for months, so yeah, to me it looked like just ignoring the stuff we already spoke about, but I was wrong about that, and that was where most of my frustration came from.  Sorry!
