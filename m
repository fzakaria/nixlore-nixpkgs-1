From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exportarr: 1.6.0 -> 1.6.1
Date: Wed, 31 Jan 2024 13:00:09 +0000
Message-ID: <284676.c1919059463@nixpkgs.nixlore.dev>
In-Reply-To: <284676@nixpkgs.nixlore.dev>
References: <284676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284676#issuecomment-1919059463
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you ping me next time and I fix it. But just removing the code, without even trying to fix it, is not a great idea.

I don't think so. Since even the port was wrong, the test waits for a very long time and this needlessly occupies build slots on hydra builders. This is just a waste and until you are able to come up with a working test it's better to remove it.

And I was actually trying to actually fix your test, but the test doesn't even spawn a sonarr instance to configure exportarr to use it. It would have required more time than I was willing to spend. Why put the blame on me now for removing code that should have never made its way into nixpkgs in the first place?
