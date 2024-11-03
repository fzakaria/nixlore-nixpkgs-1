From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non deterministic build failure: zynaddsubfx
Date: Sun, 03 Nov 2024 22:34:19 +0000
Message-ID: <353482.c2453602073@nixpkgs.nixlore.dev>
In-Reply-To: <353482@nixpkgs.nixlore.dev>
References: <353482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353482#issuecomment-2453602073
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait a second, this was fixed about a year ago: https://github.com/zynaddsubfx/zynaddsubfx/commit/ef392d964724236d7c845ff0e5529eed077fbe98

It's just not in the latest release. I think I might just backport the fix for the test then.
