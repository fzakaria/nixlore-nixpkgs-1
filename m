From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Tue, 01 Apr 2025 11:26:01 +0000
Message-ID: <393458.c2769044987@nixpkgs.nixlore.dev>
In-Reply-To: <393458@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#issuecomment-2769044987
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remember reading a discussion somewhere, but can't find the source right now, where it was argued that env should only contain strings, not lists etc. - the "caller" should make sure to turn lists into strings already.

I briefly looked at usages of `NIX_CFLAGS_COMPILE` and it was treated as a string, but there are hundreds of usages and I didn't check all of them.
