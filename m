From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_plugdata_0.8.0_=E2=86=92_0.8.3?=
Date: Thu, 29 Aug 2024 07:38:45 +0000
Message-ID: <302541.c2316919005@nixpkgs.nixlore.dev>
In-Reply-To: <302541@nixpkgs.nixlore.dev>
References: <302541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302541#issuecomment-2316919005
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tried updating to 0.9.X a few weeks ago as well .... I am not sure what's wrong. I don't know whether to blame JUCE or plugdata. I wonder if any other issues mention similar problems. I personally haven't seen any problems like this before with JUCE, so I'm tempted to blame plugdata, but I don't know what part of it.

Given that it builds with this commit, it seems like it would be simple enough to bisect and find what commit broke it, but I tried doing that when I made this package and I couldn't find what made it break. (and, the commit that's currently in the package is the latest one I could get to build.)

I feel like we might need a CMake expert to figure this out.
