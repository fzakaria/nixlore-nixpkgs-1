From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] gerrit: 3.10.2 -> 3.10.3
Date: Sat, 30 Nov 2024 21:52:02 +0000
Message-ID: <360562.r2471169288@nixpkgs.nixlore.dev>
In-Reply-To: <360562@nixpkgs.nixlore.dev>
References: <360562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360562#pullrequestreview-2471169288
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a glance, I see quite a few things in the patch notes that have potential for breakage. This reads more like a minor release than a patch release with changed behaviour, major refactors and new features.

Stable should generally only receive changes that either must happen regardless (i.e. security) or have little potential for breakage any by breakage I mean any kind of breakage, including spacebar heaters.

Unless there is very good reason to, we should not change stable.
