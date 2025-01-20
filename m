From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 20 Jan 2025 23:39:25 +0000
Message-ID: <374771.c2603365454@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2603365454
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one more reason the test fails. The package depends on [pciid-parser](https://crates.io/crates/pciid-parser) which uses a [hardcoded](https://docs.rs/pciid-parser/0.7.2/src/pciid_parser/lib.rs.html#20) list of paths to lookup PCI database.
