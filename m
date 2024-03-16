From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overview of the Apple source releases bump
Date: Sat, 16 Mar 2024 00:38:50 +0000
Message-ID: <273425.c2000814271@nixpkgs.nixlore.dev>
In-Reply-To: <273425@nixpkgs.nixlore.dev>
References: <273425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273425#issuecomment-2000814271
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re source selection, I haven't really thought about it. I think it would currently go in the wrong direction though, it enables subbing SDK things into a "source release" rather than the other way around, which I think is what we'd actually want, i.e., start from an SDK and only overlay bits of source releases when we manage to make them functional enough?

I think we’re on the same page. Take an SDK then replace bits with source releases (or source-derived headers plus stubs) as we make them work.

> The compatibility is not an explicit policy, it's just a consequence of Apple's source dump model of FOSS.

It was actually system_cmds I got updated not adv_cmds. Prompted by https://github.com/NixOS/nixpkgs/pull/295650, I’m planning to open a PR to update it once I confirm the stdenv bootstrap builds on both x86_64-darwin and aarch64-darwin.
