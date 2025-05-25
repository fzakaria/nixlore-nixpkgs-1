From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows: cleanup & refactor checkouts
Date: Sun, 25 May 2025 18:42:00 +0000
Message-ID: <410791.c2907998801@nixpkgs.nixlore.dev>
In-Reply-To: <410791@nixpkgs.nixlore.dev>
References: <410791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410791#issuecomment-2907998801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther why do you actually need a .git? Could you not get rid of this before running nix instead of whatever breaks with the current shallow clone worktree? Hopefully the fix in nix is soon there, but just in case.
