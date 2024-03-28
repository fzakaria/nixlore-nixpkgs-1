From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Thu, 28 Mar 2024 07:21:24 +0000
Message-ID: <296361.c2024563247@nixpkgs.nixlore.dev>
In-Reply-To: <296361@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#issuecomment-2024563247
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[As discussed](https://matrix.to/#/!RRerllqmbATpmbJgCn:nixos.org/$VEVI1L6KjYvwSH53AuOWDZGIfCUlehVMZ06gBaQHJWg?via=nixos.org&via=matrix.org&via=tchncs.de) with @ElvishJerricco on matrix, `DynamicUser` is preferable to explicit one, and since the `StateDirectory` for dynamic user is always under `/var/lib/` it doesn't make sense to keep it configurable. The module test now works with on-disk db, so this PR is now again ready for review.
