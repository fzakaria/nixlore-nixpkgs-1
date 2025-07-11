From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxsqlite3: build in parallel; add test
Date: Fri, 11 Jul 2025 14:43:03 +0000
Message-ID: <424078.c3062599689@nixpkgs.nixlore.dev>
In-Reply-To: <424078@nixpkgs.nixlore.dev>
References: <424078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424078#issuecomment-3062599689
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Illegal instruction` error on x86_64-linux machines without AVX support. There is a `vpxor` instruction, among others.
