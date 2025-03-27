From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] strace: 6.13 -> 6.14, split man output
Date: Thu, 27 Mar 2025 13:16:17 +0000
Message-ID: <393694.c2758009654@nixpkgs.nixlore.dev>
In-Reply-To: <393694@nixpkgs.nixlore.dev>
References: <393694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393694#issuecomment-2758009654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we promise that disabling man pages will mean you never
get them.  Personally wouldn't have backported the output change as
people can rely on outputs, but doubt that's happening in this case so
not a big deal and not worth reverting.
