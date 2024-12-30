From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Mon, 30 Dec 2024 22:30:01 +0000
Message-ID: <327052.c2565972820@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2565972820
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo I added your changes to this PR and updated to the latest Z3 4.13.

Had a discussion with @RossComputerGuy - due to Z3 currently being partially broken in 24.11 we are going to try to prioritize getting it merged and backported. It is indeed worth leaving those patches in for now - we currently don't want to break backwards compatibility by dropping old Z3 versions though fixing them is worth it, though I will likely drop all the old versions in 25.05 if nothing else depends on them (I think it's really only `fstar` that's the only holdout on 4.8 now)...
