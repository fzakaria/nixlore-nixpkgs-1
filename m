From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: sourcehut: fix some binary paths
Date: Sun, 23 Jun 2024 22:31:19 +0000
Message-ID: <314917.r2134423369@nixpkgs.nixlore.dev>
In-Reply-To: <314917@nixpkgs.nixlore.dev>
References: <314917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314917#pullrequestreview-2134423369
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for being late.
I see no issues with the changes, I tested them directly on an AArch64 machine and the timers run without problems.
The pre-exec statements also run without problems, and the DB is intact, so no adverse effects on that front, either.

Reviewed-by: nessdoor <nessdoor@users.noreply.github.com>
