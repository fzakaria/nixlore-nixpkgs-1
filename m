From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] haskellPackages: update stackage and hackage
Date: Mon, 30 Oct 2023 14:48:11 +0000
Message-ID: <262645.c1785380903@nixpkgs.nixlore.dev>
In-Reply-To: <262645@nixpkgs.nixlore.dev>
References: <262645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262645#issuecomment-1785380903
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @turion,

there is a build error in monad-bayes: https://hydra.nixos.org/build/239250533/nixlog/3

From the looks of it, it’s a classical "test files missing in hackage tar ball" problem. I would suggest temporarily disabling the checks.
