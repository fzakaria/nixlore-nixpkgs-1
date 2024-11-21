From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Thu, 21 Nov 2024 10:40:20 +0000
Message-ID: <353897.r2450974054@nixpkgs.nixlore.dev>
In-Reply-To: <353897@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#pullrequestreview-2450974054
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Firstly thank you for the PR and looking at aarch64-darwin compatibility. :rocket:

---

The fork is relatively new.
If we are to adopt it now I think it should be named differently rather than treating it as a continuation. Other reasons to add it under a fresh name include the disclaimer in the README plus a logo change.

I'm in favor of keeping ryujinx og as is currently with the source mirror.

> If you would like a version more preservative fork of Ryujinx, check out [ryujinx-mirror](https://github.com/ryujinx-mirror/ryujinx).
(from the greemdev/ryujinx readme)

Adding `ryujinx-mirror` for the more og+ experience (as accepted by both projects)

And adding `ryujinx-<something>` for greemdev/ryujinx. I don't fully understand their distinction between not being a revival but also going beyond the og+ tweaks ryujinx-mirror are aiming for. I guess QoL means larger tweaks but still not significant changes that'd qualify for a revival project.

I'm thinking `ryujinx-greemdev` would be the most obvious but I'm open to hearing what the devs think.
I'd say `ryujinx-qol` is maybe a bit too much, I could imagine some other forks popping up offering ryujinx qol improvements. Maybe the project is interested in rebranding `QoLjinx` :sweat_smile: ?

Naming is hard as always but I'm just floating some ideas here. :slightly_smiling_face:

**TL;DR:** I'd love to package the project but I think it needs a distinct name to differentiate it from og (same as I would want for the more true-to-og mirror project)
