From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsduck: Build fail on aarch64 darwin due to localhost test
Date: Fri, 13 Jun 2025 16:09:45 +0000
Message-ID: <416484.c2970857987@nixpkgs.nixlore.dev>
In-Reply-To: <416484@nixpkgs.nixlore.dev>
References: <416484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416484#issuecomment-2970857987
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the issue: https://github.com/NixOS/nixpkgs/pull/416483

You can test with `nix build github:siriobalmelli/nixpkgs/sb/fix/tsduck#tsduck`
