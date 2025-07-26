From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Sat, 26 Jul 2025 18:22:52 +0000
Message-ID: <383165.c3122199234@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3122199234
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a GHC ticket to expose an argument to `./configure` to allow overriding whether we are cross compiling without having to edit the script: https://gitlab.haskell.org/ghc/ghc/-/issues/26236

Of course we probably won't be able to benefit from this for a while.
