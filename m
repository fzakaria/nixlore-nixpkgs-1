From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Thu, 28 Aug 2025 21:48:39 +0000
Message-ID: <422792.c3235040157@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3235040157
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this PR is blocked from merging, maybe we could make it an option (default off) so people who want it can easily enable it?

Can you contribute a test report please? [There's a test scenario here.](https://github.com/NixOS/nixpkgs/issues/422068#issuecomment-3040309280).  Don't forget to add your Desktop Environment / Window Manager / Compositor details.

I strong prefer not adding more options to the package. I believe we can either decide this works for the majority of users (this is where more test reports help) and ship it at the odds of breaking a few, or if we have more negative results with more clues on what isn't working out we try to dig deeper into the most common blockers and fix them.
