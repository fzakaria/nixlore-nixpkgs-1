From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storcli: 7.2309.00 -> 7.2904.00, move to by-name
Date: Sat, 13 Apr 2024 09:02:19 +0000
Message-ID: <303694.c2053582076@nixpkgs.nixlore.dev>
In-Reply-To: <303694@nixpkgs.nixlore.dev>
References: <303694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303694#issuecomment-2053582076
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I just added an `installCheckPhase` to make sure the program can actually be run.~
edit: replaced with `testers.testVersion`.
