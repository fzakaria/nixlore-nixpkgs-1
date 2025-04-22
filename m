From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Tue, 22 Apr 2025 19:32:44 +0000
Message-ID: <396553.c2822291269@nixpkgs.nixlore.dev>
In-Reply-To: <396553@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#issuecomment-2822291269
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, it looks like the next release of ponyc will also update the LLVM version to 17.0.1, so more changes may be needed above to match that.

Given that @numinit is blocked and ponyc is currently broken, should we consider his suggestion of including tristin's patch to get ponyc building again on unstable and then do a new PR for 0.59.0?
