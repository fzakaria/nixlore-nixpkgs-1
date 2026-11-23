From: "avikivity" <avikivity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Mon, 23 Nov 2026 12:17:56 +0000
Message-ID: <314888.c7100822152@nixpkgs.nixlore.dev>
In-Reply-To: <314888@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#issuecomment-7100822152
X-GitHub-Login: avikivity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest to add support for [pressure stall information](https://docs.kernel.org/accounting/psi.html) so we can back off on expensive PGO/LTO builds.
