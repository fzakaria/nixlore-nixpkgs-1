From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: `xdg.portal.config.sway.default` should be list
Date: Wed, 30 Oct 2024 00:25:24 +0000
Message-ID: <352188.c2445562398@nixpkgs.nixlore.dev>
In-Reply-To: <352188@nixpkgs.nixlore.dev>
References: <352188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352188#issuecomment-2445562398
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @midirhee12 Is there any error you are seeing? I'm typing this from sway with the change in the PR you linked and screensharing, camera and FF idle inhibit all work as expected. What functionality is missing for you? `lib.mkForce` is your friend btw.

For example, [in a project of mine](https://codeberg.org/MidOS/mid-layer/src/branch/main/modules/desktops/sway.nix#L50), kde is needed for some Qt applications. Recently, we one of our contributors had to make a fork and change this to `mkForce` which they are about to PR. With that said, I think this is far from what should be default.

But regardless, this introduced a breaking change and shouldn't have been backported to a stable release.
