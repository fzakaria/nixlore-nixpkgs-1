From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.useLibsFrom: consider reverting or changing the interface
Date: Wed, 20 Mar 2024 15:54:47 +0000
Message-ID: <283517.c2009914197@nixpkgs.nixlore.dev>
In-Reply-To: <283517@nixpkgs.nixlore.dev>
References: <283517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283517#issuecomment-2009914197
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge raised an excellent point in https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1531904258:

> I agree with switching to `.override` now, but I'd like to emphasize that the issue is relevant in the short term (1mo) too because it'll be harder to delete the adapter after `24.05`

Is there a way to track this issue as something which should be addressed prior to 24.05?
