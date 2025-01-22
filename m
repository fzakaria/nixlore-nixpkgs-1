From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: disable leak detection in test suite
Date: Wed, 22 Jan 2025 09:10:14 +0000
Message-ID: <375214.c2606670592@nixpkgs.nixlore.dev>
In-Reply-To: <375214@nixpkgs.nixlore.dev>
References: <375214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375214#issuecomment-2606670592
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments. I cannot reproduce this. When I run `nix-build --check -A python3Packages.nanobind` on the lastest `master` (fce7e6438027d87548010ec786bf55611b70e61c), all tests run through. Can you give me more detailed instructions how I can reproduce python crashing at the end of the tests?
