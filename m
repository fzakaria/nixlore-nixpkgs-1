From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Thu, 31 Oct 2024 14:24:38 +0000
Message-ID: <352608.c2450011470@nixpkgs.nixlore.dev>
In-Reply-To: <352608@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#issuecomment-2450011470
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think you can attribute one email message by Thomas Bushnell (who is not a lawyer) that is cited as having happened to coin a commonly‐used rubric to the Debian project as a whole. The Debian project *did* make a decision on Open Watcom, which is why they did not package it, so we are not simply independently re‐applying their rubric ourselves. The Vim license clause also includes the text “When it is completely impossible to contact the maintainer, the obligation to send him your changes ceases.”; I wouldn’t be surprised if that was added because of that discussion, though I have not reviewed the history of Vim’s licensing, but clearly Debian’s position on the current version of the Vim licence is not the position that Thomas Bushnell had in one email message in 2002 about whatever version of the licence was current at the time.

By your standard, we would never make any changes to `lib/licenses.nix` at all before finishing an RFC bikeshed on establishing a legal team, and could never add new software with previously unknown licences because who can say whether they’re FOSS or not? I agree that our licence compliance needs a lot more work and better structure, but I consider this case to be fairly clear‐cut and I think making sure we actually comply with the basic notice preservation requirements of our unambiguously FOSS licences is a far bigger priority than appointing licensing czars. Note that we are the only distribution other than Haiku(!) that packages Open Watcom at all.
