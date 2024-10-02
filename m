From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: `\xc2\xa0` -> ` `
Date: Wed, 02 Oct 2024 13:25:52 +0000
Message-ID: <345898.c2388641672@nixpkgs.nixlore.dev>
In-Reply-To: <345898@nixpkgs.nixlore.dev>
References: <345898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345898#issuecomment-2388641672
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `nixos/doc/manual/release-notes/rl-2311.section.md` looks intentional and correct to me, though I suppose it could just be an Alt key mishap. Anyway, this doesn’t touch any of my own carefully‐picked codepoints so I have no desire to get in the way 😆

Edit: To clarify my intention in commenting at all, I just don’t want to get to a point where we’re prophylactically telling people to get rid of correct use of the character set we already write our documentation and comments in because “it’s weird”. Just because our language’s string handling is stuck in the 1960s doesn’t mean our English should be. I have no objection to merging this PR.
