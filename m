From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytestCheckHook: fix Bash heredoc EOF outside subshell
Date: Sat, 03 May 2025 18:23:33 +0000
Message-ID: <403973.r2813282482@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973#pullrequestreview-2813282482
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should add a test that covers the functionality inside the heredoc. This would then be a test that actually fails when anything like this breaks. Given that the whole subshell / kill etc. stuff is rather hacky, this would make me feel much better about it.
