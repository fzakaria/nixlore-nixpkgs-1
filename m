From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `python2Packages` fail the evaluation due to `dependencies` in the environment.
Date: Fri, 06 Sep 2024 20:21:38 +0000
Message-ID: <340183.c2334755110@nixpkgs.nixlore.dev>
In-Reply-To: <340183@nixpkgs.nixlore.dev>
References: <340183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340183#issuecomment-2334755110
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we don't recurse into these package sets we cannot guarantee things won't break all the time. And for that we'd need someone to care about pypy a lot.
