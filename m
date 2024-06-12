From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.pdftotext
Date: Wed, 12 Jun 2024 22:16:24 +0000
Message-ID: <319365.c2163990797@nixpkgs.nixlore.dev>
In-Reply-To: <319365@nixpkgs.nixlore.dev>
References: <319365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319365#issuecomment-2163990797
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to run cabal with more verbosity. Looks like somethings weird with the cbits getting compiled.
