From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 04 Jan 2026 19:18:22 +0000
Message-ID: <370444.c3708350859@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-3708350859
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i understood correctly (?), clan's motivation for vars involved cross-node communication as facilitated by e.g. [`exports`](https://docs.clan.lol/guides/services/exports/), which wasn't viable for implementations within the scope of nixpkgs. as such, this PR may not see updates any time soon.

at the same time, the contracts PR (#432529) offers tooling around handling of secrets agnostic to storage back-ends as well, raising questions on their potential [integration](https://github.com/ibizaman/selfhostblocks/issues/467).
