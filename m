From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:51:11 +0000
Message-ID: <406825.c2881669484@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2881669484
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to figure out why the process job is suddenly complaining, it wasn't on my fork. Rebased fork and testing to see.

So that also fails... I guess *some* recent change to the workflows broke it? No idea what.

~~Going to try reverting the CI Nixpkgs bump, though I doubt it.~~ It was the bump. Cool! Will test and see what could possibly be going wrong that stuff is now being pulled into the closure. Update: *it's Nix itself.* Going to try smuggling the outpaths across the ~~border~~ boundary with crimes.
