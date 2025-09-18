From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 18 Sep 2025 02:01:04 +0000
Message-ID: <394444.c3305119812@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3305119812
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve built a whole bunch of stuff on a local integration branch including this and https://github.com/NixOS/nixpkgs/pull/442167 now, and thanks to the efforts of @K900 and @nim65s we’ve also built the NixOS graphical ISO and more, and picked up a lot of fixes along the way. We’ll run through another quick round of builds now that stuff has been tidied up and integrated, but I think this will be ready to merge into `staging` just in time for the next cycle in the next day or two, at which point we’ll find all the *other* stuff that breaks and probably have some of the longest couple weeks on record.

Thanks @biodranik for sticking with this PR for so long, especially as a first contribution! I swear we usually get stuff merged faster than this; this one is an unusually wide‐impact breaking change and everyone interested in pushing this forward had a good few months juggling other priorities and, frankly, putting off dealing with the file‐mangling hook. I’m hopeful that with the amount of pre‐merge validation and fixing we’ve gone through in the past couple weeks this will go relatively smoothly through `staging-next`, but I still expect plenty of regressions in packages closer to the leaves of the tree that we’ll have to deal with during Zero Hydra Failures for the upcoming stable release.

I hope I am on a beach somewhere when they release CMake 5.
