From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 06:49:20 +0000
Message-ID: <263082.c1778621931@nixpkgs.nixlore.dev>
In-Reply-To: <263082@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#issuecomment-1778621931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Yeah it's gonna pass CI.~

Edit: well, it didn't produce any `lib.warn`ings.  But I borked something with musl binutils.
