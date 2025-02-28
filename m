From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/grub: generate BLS entries"
Date: Fri, 28 Feb 2025 20:20:24 +0000
Message-ID: <385879.c2691480097@nixpkgs.nixlore.dev>
In-Reply-To: <385879@nixpkgs.nixlore.dev>
References: <385879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385879#issuecomment-2691480097
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops you're right, sorry, looks like indeed I did not explicitly say that it would be removing all entries when generating the BLS entries. (It was supposed to.)

I'm amending the test case commit so it says it.
