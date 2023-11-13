From: "hypevhs" <hypevhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sensei: patch flaky test
Date: Mon, 13 Nov 2023 05:10:07 +0000
Message-ID: <266911.c1807487071@nixpkgs.nixlore.dev>
In-Reply-To: <266911@nixpkgs.nixlore.dev>
References: <266911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266911#issuecomment-1807487071
X-GitHub-Login: hypevhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, apparently fetchpatch strips out the entire header. I made a mistake in thinking it was suitable to use alongside nix-prefetch-url. Rookie mistake!

Anyway, haskell-updates' sensei builds and runs great. Thanks.
