From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh, openssh_hpn, openssh_gssapi: 9.8p1 -> 9.9p1
Date: Wed, 23 Oct 2024 15:05:11 +0000
Message-ID: <350699.c2432544729@nixpkgs.nixlore.dev>
In-Reply-To: <350699@nixpkgs.nixlore.dev>
References: <350699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350699#issuecomment-2432544729
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a hint in the release notes about the removal of DSA signature algorithm?

It's already off by default in 24.05 since 6ee4b8c8bf815567f7d0fa131576d2b8c0a18167.

I'm not sure if we should be more pro-active than upstream on the final removal, in any cases if we do I would prefer to do it in a dedicated PR, it does not need to be tied to the upgrade.
