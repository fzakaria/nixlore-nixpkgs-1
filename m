From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Sun, 01 Dec 2024 17:52:34 +0000
Message-ID: <359744.c2510155481@nixpkgs.nixlore.dev>
In-Reply-To: <359744@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#issuecomment-2510155481
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reimplemented this PR and made `buildGoModule` form `GOFLAGS` at build time at the beginning of `buildPhase` and `checkPhase.`
