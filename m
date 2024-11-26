From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: comby fails to build for aarch64-darwin on 24.11
Date: Tue, 26 Nov 2024 06:42:24 +0000
Message-ID: <359193.c2499787805@nixpkgs.nixlore.dev>
In-Reply-To: <359193@nixpkgs.nixlore.dev>
References: <359193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359193#issuecomment-2499787805
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is a bug in https://github.com/mirage/mirage-crypto/issues/216. they use a counter that increments at 24mhz and expect a new value every call.

I see...it seems specific to Darwin though? This builds fine on `aarch64-linux`.
