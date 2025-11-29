From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fints2ledger
Date: Sat, 29 Nov 2025 08:35:39 +0000
Message-ID: <370759.c3591473207@nixpkgs.nixlore.dev>
In-Reply-To: <370759@nixpkgs.nixlore.dev>
References: <370759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370759#issuecomment-3591473207
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I could not reproduce this locally or in the CI, because the flake used a locked version from the flake.lock that still had hledger 1.43.

How are you including this in your own flake?
Maybe I don't understand fully how/when the flake is locked.

In any case I also [updated fints2ledger](https://github.com/MoritzR/fints2ledger/pull/41) and relaxed its version bounds so that it builds with the latest nixpkgs.
