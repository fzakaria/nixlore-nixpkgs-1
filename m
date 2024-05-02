From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Thu, 02 May 2024 09:17:30 +0000
Message-ID: <308395.c2089986636@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2089986636
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait what? this has got me confused. multiple people tell me that the tutorials might be too new; and that does seem to be the case! other scenarios, not called `tutorial`, from `pak64` seem to work just fine??

for reference, the reason i marked as draft is because the tutorials from `pak128`, `pak64` and `pak192.comic` all were broken. i figured something must have gone wrong in my package, since how could they all be broken at the same time, in the same way? (all tabs on the tutorial menu showed `(null)` and then reloading caused an error in the scripts).

but apparently, it really is the tutorials? because i just confirmed that other scenarios in `pak64` work just fine. and the other scenarios in `pak128` work too.

so... i guess i didn't do anything wrong with `pak64` and `pak128`?

but `pak192.comic` was genuinely on a too recent version:

from its [`README.md`](https://github.com/Flemmbrav/Pak192.Comic/blob/711a6fa4ca993752ec219c9b1e4702ca9d442324/README.md?plain=1#L21-L22):

> Since this is a nightly pakset, it may not run with the Simutrans version you have already installed.

and the version i was shipping was `0.7.1`, released this february. the game version is about 2 years old. so, let's... not do that. i'm gonna revert it to an older version. game version `123.0.1` knows about v0.6-rc2 of `pak192.comic`, so i'm gonna use the actual release version of `v0.6`. that version doesn't actually have a tutorial, so no tutorial woes in there i guess?
