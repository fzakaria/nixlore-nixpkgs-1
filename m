From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Sat, 26 Jul 2025 20:34:15 +0000
Message-ID: <424162.c3123361972@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3123361972
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aidalgol No, just the test suite of `doctest`. This was due to a mistake in https://github.com/NixOS/nixpkgs/commit/24648489c3d9932d452a31c5f6ee6a23098c852f and has been fixed. I was wondering, though, why *does* it it depend on GHC 9.12?
