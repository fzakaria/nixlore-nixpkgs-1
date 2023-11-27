From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 27 Nov 2023 16:29:56 +0000
Message-ID: <261378.r1750850468@nixpkgs.nixlore.dev>
In-Reply-To: <261378@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#pullrequestreview-1750850468
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- auto-epp

I also built the manual with `nix build github:nixos/nixpkgs/refs/pull/261378/head#htmlDocs.nixosManual`.
Couple of nits, yet to test building the module.
