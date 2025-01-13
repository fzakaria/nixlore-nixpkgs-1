From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Mon, 13 Jan 2025 20:32:31 +0000
Message-ID: <373522.c2588136711@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#issuecomment-2588136711
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, why is OfBorg skipping the test ? https://github.com/NixOS/nixpkgs/pull/373522/checks?check_run_id=35548340273
```
OfBorg / nixos/public-inbox, nixos/public-inbox.passthru.tests on x86_64-linux skipped Jan 13, 2025 in 0s
No attempt

The following builds were skipped because they don't evaluate on x86_64-linux: nixos/public-inbox, nixos/public-inbox.passthru.tests

Details
Partial log

Cannot nix-instantiate `nixos/public-inbox` because:
error: attribute 'nixos/public-inbox' in selection path 'nixos/public-inbox' not found

Cannot nix-instantiate `nixos/public-inbox.passthru.tests` because:
error: attribute 'nixos/public-inbox' in selection path 'nixos/public-inbox.passthru.tests' not found
```
