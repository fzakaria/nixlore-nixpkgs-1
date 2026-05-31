From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testEqualContents: false positive on directory size
Date: Sun, 31 May 2026 13:56:55 +0000
Message-ID: <393375.c4586930908@nixpkgs.nixlore.dev>
In-Reply-To: <393375@nixpkgs.nixlore.dev>
References: <393375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393375#issuecomment-4586930908
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed upstream; see https://github.com/NixOS/nixpkgs/pull/393381#issuecomment-2766703347
- Tests pass `nix-build -A tests.testers.testEqualContents`, although the bug was nondeterministic because of file system details
- No new reports that I'm aware of

Looks resolved to me 🎉
