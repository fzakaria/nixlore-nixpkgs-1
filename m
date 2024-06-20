From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] haskellPackages: Pass ghc-options in generic-builder when cross-compiling
Date: Thu, 20 Jun 2024 13:38:43 +0000
Message-ID: <321255.c2180729969@nixpkgs.nixlore.dev>
In-Reply-To: <321255@nixpkgs.nixlore.dev>
References: <321255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321255#issuecomment-2180729969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wondered the same, test coverage is certainly not high. Although.. I'd assume the risk to be rather low. The `crossCabalFlags` are so basic and essential to cross-compiling that they should have made a problem already in the limited tests we did?
