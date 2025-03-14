From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Fri, 14 Mar 2025 15:09:11 +0000
Message-ID: <383528.c2724987905@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2724987905
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no matter how I layout the optionalString blocks, this seems to change whitespace of the installPhase bash script even for native ghc, causing mass rebuild.
Maybe we want some util that removes blank lines to make these changes less disruptive?
