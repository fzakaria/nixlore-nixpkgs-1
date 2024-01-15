From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/build-support/writers/test.nix is dead code
Date: Mon, 15 Jan 2024 12:00:06 +0000
Message-ID: <277521.c1892033640@nixpkgs.nixlore.dev>
In-Reply-To: <277521@nixpkgs.nixlore.dev>
References: <277521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277521#issuecomment-1892033640
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure where the other pkgs.tests are run by ofborg? but generally tests can be run like this in a checkout of nixpkgs:
`nix-build . -A tests.writers`
