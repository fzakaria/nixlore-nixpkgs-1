From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsPlain.<system>: init
Date: Thu, 24 Jul 2025 14:57:05 +0000
Message-ID: <423281.r3052039536@nixpkgs.nixlore.dev>
In-Reply-To: <423281@nixpkgs.nixlore.dev>
References: <423281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423281#pullrequestreview-3052039536
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have enough "feel" for writing performance-optimized nix code to tell how much effect this has.

I do know that we regret the decision to expose `pkgsXXX` stuff on the top-level, so there would need to be a *very* good justification for it at this stage. Can we do without that?
