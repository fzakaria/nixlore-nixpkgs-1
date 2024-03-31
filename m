From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Sun, 31 Mar 2024 21:47:50 +0000
Message-ID: <300532.c2028913104@nixpkgs.nixlore.dev>
In-Reply-To: <300532@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#issuecomment-2028913104
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be easy to add a test case for this/the lint inherit stuff in general?

Not sure about how is that supposed to be done. I mean, it's not like there's a package in nixpkgs that does not build because of this issue, should I make up a dummy Rust package that would depend on workspace lint inheritance?
