From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.3 -> 9.4
Date: Wed, 01 Nov 2023 18:53:09 +0000
Message-ID: <264215.c1789482841@nixpkgs.nixlore.dev>
In-Reply-To: <264215@nixpkgs.nixlore.dev>
References: <264215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264215#issuecomment-1789482841
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also #252165 which also drops some patches. Can you drop them here as well?

AFAIU those were dropped around `9.0 -> 9.1` update (and a bit pater). `coreutils` does not apply any patches in `9.3`. I dropped `aarch64`-specific `sed '2i print "Skipping tail assert test"; exit 77' -i ./tests/tail-2/assert.sh` from there.
