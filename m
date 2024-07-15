From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Mon, 15 Jul 2024 12:21:35 +0000
Message-ID: <327136.c2228375639@nixpkgs.nixlore.dev>
In-Reply-To: <327136@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2228375639
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siriobalmelli thanks for your comment -- I'm also seeing a build failure for caligula. Looking at its package, it specifies `RUSTFLAGS` so should be a good test case (in addition to a local package I'm build as debug to makes sure the PR works).
