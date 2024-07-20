From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2-bin: 1.7.5919 -> 2.1.17, derivation improvements
Date: Sat, 20 Jul 2024 14:27:42 +0000
Message-ID: <328620.c2241168614@nixpkgs.nixlore.dev>
In-Reply-To: <328620@nixpkgs.nixlore.dev>
References: <328620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328620#issuecomment-2241168614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (because we need the meta attributes from it)

This is a bit strange. Since, at least in theory, Nix is lazy *and* this is not building PCSX2 source, but merely grabbing pcsx2.meta (a thing that does not trigger building), the error should not happen.

Maybe the usage of `lib.inspect.*` is triggering some bug? I think it deserves some investigation...
