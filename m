From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fints2ledger
Date: Sat, 29 Nov 2025 03:06:30 +0000
Message-ID: <370759.c3590937739@nixpkgs.nixlore.dev>
In-Reply-To: <370759@nixpkgs.nixlore.dev>
References: <370759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370759#issuecomment-3590937739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's due to this line which has to be updated upstream: https://github.com/MoritzR/fints2ledger/blob/132ac014644e7ed0dc43d3782d8de8e72d3f906b/fints2ledger.cabal#L85
Nixpkgs updated hledger-lib in https://github.com/NixOS/nixpkgs/pull/453350.
