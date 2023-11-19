From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: enable split sections for windows
Date: Sun, 19 Nov 2023 13:38:12 +0000
Message-ID: <268080.c1817858582@nixpkgs.nixlore.dev>
In-Reply-To: <268080@nixpkgs.nixlore.dev>
References: <268080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268080#issuecomment-1817858582
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't cross-compile GHC, *but* we an build a cross-compiling GHC for mingwW64 which doesn't work atm though: https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.haskellPackages.hello.x86_64-linux (same goes for `ghcHEAD` it seems). Still, seems good to keep in mind.
