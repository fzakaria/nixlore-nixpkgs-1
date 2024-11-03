From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Sun, 03 Nov 2024 13:49:48 +0000
Message-ID: <351868.c2453434954@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2453434954
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm now having to build chromium from source. Is there some way we can move this along without having to clear an ever shifting goal post?

From my perspective the changes here are okay, but we can't be sure we're not breaking stuff that can't be built because of unrelated breakages at the moment.

In normal times this would not be necessary, but we are in feature freeze now, and if we can't make a good case that this isn't introducing new breakage then it is likely this PR will be blocked until 24.11 is done.

In any case, I agree that fixing chromium for this bump is unreasonable.

Summoning @RossComputerGuy to decide whether this can be merged now. (See https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2448725176 and following for context).
