From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 24 Jun 2026 12:35:40 +0000
Message-ID: <371092.c4789337012@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-4789337012
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated everything, I've gotten rid of freestnd-*-hdrs (they were a hack anyways, we now have a more proper bootstrap) and I've added a necessary patch to ncurses.  In the time I've been away (for life reasons) mlibc has matured a lot which made this so much easier. I'd like the frigg patch that I fetchpatch'ed to be merged upstream (will happen soon) then this PR should be ready.

PS: I've used Claude for the changes in libgcc.nix and it's my first time using a LLM tool in nixpkgs. If there's anything I've done wrong regarding the AI/Automation Policy, let me know. Everything else has been written without automation.
