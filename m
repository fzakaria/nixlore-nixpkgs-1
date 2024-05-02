From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] chromium: 124.0.6367.91 -> 124.0.6367.118, lower version range of `--ozone-platform-hint` patch
Date: Thu, 02 May 2024 14:08:31 +0000
Message-ID: <308401.c2090591679@nixpkgs.nixlore.dev>
In-Reply-To: <308401@nixpkgs.nixlore.dev>
References: <308401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308401#issuecomment-2090591679
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously I can't build a heavy package like Chromium in that short amount of time. I looked at the changes, it looked "convincing" enough for me to hit the approve changes button. Besides this was a backport of the changes, if it was a new change to master I would have likely tried to build/match the hashes using nix-prefetch-url or ran some other tests.

I do run nixpkgs-review or build locally for quick build-able packages.

I get your point though, I will try to include a reason for approving in future even if it's a backport PR.
