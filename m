From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Sun, 15 Jun 2025 05:44:05 +0000
Message-ID: <415966.c2973516587@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2973516587
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think that is completely reasonable. We already request overrides to z3 in different packages, a full backport with an additional commit that changes the default to false should be good.

Ideally that option goes away forever for the latest version once upstream fixes the ocaml binding installation.
