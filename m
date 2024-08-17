From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sat, 17 Aug 2024 19:51:11 +0000
Message-ID: <324911.c2294959172@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2294959172
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reordered some stuff to not hide more important options behind the sea of `cfg.domains.settings`, and removed the Boot Counting assertion as it was reverted again. (third time's the charm?)

I can't think of anything else to do for this PR, so here's a `nixpkgs-review`:
---

  Result of `nixpkgs-review pr 324911` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

    2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
