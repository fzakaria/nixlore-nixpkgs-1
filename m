From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: fix build with clang 12+
Date: Sat, 20 Jan 2024 14:38:00 +0000
Message-ID: <268190.c1902115975@nixpkgs.nixlore.dev>
In-Reply-To: <268190@nixpkgs.nixlore.dev>
References: <268190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268190#issuecomment-1902115975
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a notification complaining that this code has been copied and pasted to different derivations. The comment appears to have been deleted, but I wanted to respond and explain.

This change is a workaround that was expected to be needed only short term. The proper fix belongs in either cc-wrapper or ld-wrapper. I did not implement that fix because @toonn is already working on it, and I did not want to step on that work, but these issues needed to be addressed to get the LLVM update through the staging-next cycle.
