From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 14 Jul 2025 09:03:54 +0000
Message-ID: <424162.c3068536781@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3068536781
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice It would be preferrable to merge the agda packages bump into this PR (by targeting the bump PR against `haskell-updates`). (In theory, the staging(-next) cycle after merging this PR could also be used to do that, but if we bump it here, we can be confident there won't be any regressions when merging.)
