From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: StayFree
Date: Mon, 02 Sep 2024 17:55:08 +0000
Message-ID: <338978.c2325154321@nixpkgs.nixlore.dev>
In-Reply-To: <338978@nixpkgs.nixlore.dev>
References: <338978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338978#issuecomment-2325154321
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which is permitted but discouraged if we can have a source build - unless there's some substantial reason to have the binary-based build.

If we started doing source builds for proprietary projects, we'd really need to implement `lib.licenses.illegal`.
