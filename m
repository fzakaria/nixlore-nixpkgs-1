From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Sun, 15 Mar 2026 07:33:23 +0000
Message-ID: <408290.c4062472600@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#issuecomment-4062472600
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As always, the golang binary is fine, when it passes the compiler. 
Golang binaries are statically linked and dependency free.
Its the nix E2E test env that fails. 

https://github.com/phanirithvij/terminaltrove-flake/commit/b774672ad5e2cec83c01efab294b5a8ae8c33762

... still fails tests with some parse/regex errors.

Not sure if E2E tests as a hard requirement for a simple golang cli tui make any sense here at all.
Functional tests are covered by the product internal / go typical test framework on product side.
