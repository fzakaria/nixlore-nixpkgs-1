From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymatgen: 2022.3.29 -> 2024.2.23, enable tests
Date: Tue, 27 Feb 2024 19:28:29 +0000
Message-ID: <291386.c1967449670@nixpkgs.nixlore.dev>
In-Reply-To: <291386@nixpkgs.nixlore.dev>
References: <291386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291386#issuecomment-1967449670
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's.. bad. Assume it's a fault in the c extension.

The temptation would be to disable the tests on aarch64-darwin, but really, what worse test failure can you get than a crash? Perhaps we should just disable it on aarch64-darwin entirely until someone can track it down.
