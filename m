From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Fri, 27 Jun 2025 20:57:36 +0000
Message-ID: <414847.c3014339443@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-3014339443
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dotnet 8 will be used for 1.21, we'll be fine 😅 I tried to use 1.20.12 with dotnet 8, and dotnet 8 will refuse to run any app built for dotnet 7, so we would probably need to override that in some way. But again we can just wait for 1.21 to land stable. Should dotnet 7 be removed _before_ that point in time (which we could object to if we found out), I think we could either accept our losses (mark this package as broken temporarily), or use a prerelease for nixpkgs temporarily.

Also if anyone wants to use the vintagestory prerelease, I maintain an overlay at vs2nix, previously mentioned in this thread I think.

As for right now, I just hope some committer will find out about this PR, because it's starting to collect dust... again see vs2nix if you cannot wait before this lands in unstable.
