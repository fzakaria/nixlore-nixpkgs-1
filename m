From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgsym: unbreak Hackage package
Date: Sat, 04 May 2024 10:41:40 +0000
Message-ID: <308852.c2094115222@nixpkgs.nixlore.dev>
In-Reply-To: <308852@nixpkgs.nixlore.dev>
References: <308852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308852#issuecomment-2094115222
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to the haskell package set should go to haskell-updates to avoid merge conflicts. Also make sure to include `haskellPackages` in the attribute path of the commit message to avoid confusion (i.e. ofborg can't test the package without the correct path)!
