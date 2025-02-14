From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boxx: fix build
Date: Fri, 14 Feb 2025 16:23:05 +0000
Message-ID: <382056.c2659760295@nixpkgs.nixlore.dev>
In-Reply-To: <382056@nixpkgs.nixlore.dev>
References: <382056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382056#issuecomment-2659760295
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am curious, are you actually using `boxx`/`bpycv` for anything?

As you've probably noticed, these packages aren't currently in a good place and AFAIK, neither upstream nor the current nixpkgs maintainer @lucasew are interested in supporting them.

I was originally planning to fix the build and tests in #380403 just like you did (and I did "kind of" fix the tests for boxx), but `bpycv` (the "main" package among this set of packages) is still fundamentally broken, because it is unsupported on modern versions of blender.

Following the discussion with the current nixpkgs maintainer in #379872, we decided that we might as well just remove these packages (#380443). I think that unless you are actively using `boxx` and/or `bpycv`, then removing these packages might still be preferable.

Thoughts?
