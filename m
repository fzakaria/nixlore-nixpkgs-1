From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnunet{-gtk}: 0.23.1 -> 0.24.0
Date: Thu, 27 Mar 2025 11:52:45 +0000
Message-ID: <393685.c2757765182@nixpkgs.nixlore.dev>
In-Reply-To: <393685@nixpkgs.nixlore.dev>
References: <393685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393685#issuecomment-2757765182
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather not merge this now, as it breaks packages.

Yup, I agree.

> I guess we could try to update them? taler-exchange for example, has an update (https://git.taler.net/exchange.git/tag/?h=v0.14.5)

I've updated `taler-exchange` to the commit which uses the new API and it builds. Now, I'm working on the others.

> And apologies for the nixpkgs-review noise, I am just testing nixpkgs-review-gha (https://github.com/JohnRTitor/nixpkgs-review-gha/commit/aa4ef27c6d308fa2b31f11ea223bfba98c3e4220), just one more run, I promise.

It's alright, no problem 😁
