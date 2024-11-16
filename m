From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Sat, 16 Nov 2024 20:17:34 +0000
Message-ID: <327052.c2480781810@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2480781810
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. for some reason the compiler error no longer occurs.

Of the failures below, `isabelle` seems signifcant.

  10 packages failed to build:

- acl2
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- isabelle
- isabelle-components.isabelle-linter
- pony-corral
- ponyc
- tlaps
