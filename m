From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Tue, 28 May 2024 05:56:35 +0000
Message-ID: <311411.c2134400781@nixpkgs.nixlore.dev>
In-Reply-To: <311411@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2134400781
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The work that I suggest removing? Are you talking about removing the enableStatic arguments?

Yes, the discourse page https://discourse.nixos.org/t/remove-all-enablestatic-arguments-in-nixpkgs-and-instruct-people-to-use-pkgsstatic/46092 seems to suggest removing `enableStatic`, right?
Did I read that wrong?

This would make impossible to link statically in a nixpkgs "version" like `pkgsMusl`, which is what @nh2 has made possible in many cases, see https://github.com/NixOS/nixpkgs/issues/43795

This PR is just following up on the years of effort that went into that, so I'm pinging him to weigh in.
