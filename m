From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Mon, 11 Nov 2024 14:11:34 +0000
Message-ID: <354821.r2427360532@nixpkgs.nixlore.dev>
In-Reply-To: <354821@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#pullrequestreview-2427360532
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you very much for that work, @sheevy. :blush: Happy to see the mpb support in meep. 

I've left a few suggestions for MPB and Meep directly at the corresponding lines of code. Mainly, they are some suggestions to enable the test suite and build with libctl support.

Regarding commits, we need to follow the nixpkgs commit rules. They are outlined here https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions. It seems nitpicky, but in fact the CI pipeline of ofBorg depends on well formed commit messages. The TLDR is;

  * One commit for MPB, which must read `mpb: init at 1.11.1`
  * One commit for adding MPB to meep, which could read `python3Packages.meep: add mpb support`
  * Should you want to add yourself as maintainer another commit which must be `maintainers: add sheevy`

Thank you very much for your time and effort! :sheep:
