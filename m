From: "ejstrunz" <ejstrunz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: 19712 -> 19729, fixes failing build on nixos-24.11
Date: Tue, 04 Mar 2025 12:59:55 +0000
Message-ID: <386154.c2697490892@nixpkgs.nixlore.dev>
In-Reply-To: <386154@nixpkgs.nixlore.dev>
References: <386154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386154#issuecomment-2697490892
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build errors seem to be inevitable , even on `nixos-24.11` without any changes (`nixpkgs-review rev nixos-24.11 --print-result`). I'm guessing this is normal when a package has this many dependencies?

I have not tried this on a real machine yet, as I'm unsure how I would use an external kernel package in my NixOS configuration. However, `nixosTests.kernel-generic.linux_libre` works fine.
