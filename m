From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 14 Jan 2025 09:24:10 +0000
Message-ID: <269551.c2589411143@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-2589411143
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we only compile a super simple program here, perhaps there could be a simpler way to achieve this that has a much smaller build closure. We don't really need a full-blown stdenv here. The primary difficulty I see is that we need it to be statically linked.

This could perhaps also simply be disabled in the other NixOS tests given that this is only ever intended to help human users understand that what they're doing is outside of what NixOS can support.
