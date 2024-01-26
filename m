From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/catch_conflicts: scan $out, not sys.path
Date: Fri, 26 Jan 2024 18:01:39 +0000
Message-ID: <284067.c1912466782@nixpkgs.nixlore.dev>
In-Reply-To: <284067@nixpkgs.nixlore.dev>
References: <284067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284067#issuecomment-1912466782
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what to do about the ofborg-eval & check-by-name failures; the very same commit evaluates cleanly for me locally when i.e. running "nix build .#poetry-core". ~I wonder whats an efficent way to reproduce this locally?~ nixpkgs-review ofc :)

Issue seems to be independent of this change, can reproduce with on `nix build .#python3.pkgs.aioconsole` on `python-updates`. Probably going to close this and re-target staging?
