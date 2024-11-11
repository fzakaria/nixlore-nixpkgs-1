From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix clang-19 by using system libgit2 / lib
Date: Mon, 11 Nov 2024 19:21:06 +0000
Message-ID: <355124.c2468872613@nixpkgs.nixlore.dev>
In-Reply-To: <355124@nixpkgs.nixlore.dev>
References: <355124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355124#issuecomment-2468872613
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps there is a more targeted way to just update one header file in a vendored package without needed to regenerate a Cargo.lock which updates more dependencies than needed.

Maybe you could use the `substituteInPlace $cargoDepsCopy` [pattern](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22substituteInPlace+%24cargoDepsCopy%22&type=code)?
