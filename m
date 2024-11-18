From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some haskellPackages on x86_64-darwin have a broken package db due to store corruption on a Hydra builder
Date: Mon, 18 Nov 2024 10:20:13 +0000
Message-ID: <356741.c2482582931@nixpkgs.nixlore.dev>
In-Reply-To: <356741@nixpkgs.nixlore.dev>
References: <356741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356741#issuecomment-2482582931
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that forcing a rebuild of `magic` and `filepath-bytestring` are enough to make `git-annex` succeed again. It is unfortunately hard to tell how many packages are actually affected.

https://github.com/NixOS/nixpkgs/pull/356918

The issue will probably only properly be fixed by a future staging rotation.
