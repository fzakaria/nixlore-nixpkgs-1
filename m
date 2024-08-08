From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 08 Aug 2024 11:54:19 +0000
Message-ID: <326094.c2275635763@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2275635763
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, indeed that's what it does. And of course a proper fix is better.

But I think https://github.com/NixOS/nixpkgs/pull/261801 is still valuable because:
- it works
- it's 1 line of ~fix~ workaround
- it's available today (actually, since October 2023!)
- doesn't harm
- it could even be backported to stable, as a mostly-backwards-compatible fix.

This one PR is still draft after 1 month. I'm afraid it could become stale, or reach a dead end just like https://github.com/NixOS/nixpkgs/pull/302385 did.

And if it doesn't... perfect! Just remove my workaround once it works. Still no reason to ignore https://github.com/NixOS/nixpkgs/pull/261801 IMHO 😊
