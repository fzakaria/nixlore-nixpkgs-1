From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 20:14:01 +0000
Message-ID: <322042.c2192546655@nixpkgs.nixlore.dev>
In-Reply-To: <322042@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#issuecomment-2192546655
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `aarch64-darwin` build on master has the same issue.
https://hydra.nixos.org/build/264481981

And `x86-darwin` has it's own issues.
https://hydra.nixos.org/build/264482265

I'm wondering how/why the darwin builds run the tests when the linux builds don't.
https://hydra.nixos.org/build/263558079/log
https://hydra.nixos.org/build/264482315/log
