From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sat, 18 Jan 2025 23:00:25 +0000
Message-ID: <371032.c2600265037@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2600265037
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding my failing packages above:

These now build
 [🐧❌] haskellPackages.jsaddle-webkit2gtk @alexfmpe
 [🐧❗] haskellPackages.jsaddle-hello @alexfmpe
 [🐧❌] haskellPackages.reflex-dom-core @alexfmpe
 [🐧❗] haskellPackages.reflex-dom @alexfmpe @maralorn

This one is fixed by https://github.com/NixOS/nixpkgs/pull/374900
 [🐧❌] haskellPackages.proto3-wire @alexfmpe

These are blocked by `large-generics` supporting 9.8 (non trivial)
 [🐧❌] haskellPackages.large-generics @alexfmpe
 [🐧❗] haskellPackages.large-records @alexfmpe
 [🐧❗] haskellPackages.proto3-suite @alexfmpe

These have since been fixed upstream and released on hackage. I'm tempted to just wait for it to fix itself.
 [🐧❌] haskellPackages.cli-git @alexfmpe
 [🐧❗] haskellPackages.nix-thunk @alexfmpe
 [🐧❌] haskellPackages.gargoyle @alexfmpe
 [🐧❗] haskellPackages.gargoyle-postgresql @alexfmpe
 [🐧❗] haskellPackages.gargoyle-postgresql-connect @alexfmpe
 [🐧❗] haskellPackages.gargoyle-postgresql-nix @alexfmpe
