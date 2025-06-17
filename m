From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: 1.4.19 -> 1.4.20
Date: Tue, 17 Jun 2025 06:28:27 +0000
Message-ID: <416046.c2979103232@nixpkgs.nixlore.dev>
In-Reply-To: <416046@nixpkgs.nixlore.dev>
References: <416046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416046#issuecomment-2979103232
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I assume I must have confused the tail in https://github.com/NixOS/nixpkgs/runs/43995271425 with some other staging PR tab i had open where I already had checked ofborg to find that the builder had timed out. The fact that the `10.rebuild-darwin-stdenv` label is missing did not help either. 

Skimming through `ci/eval/compare/default.nix` it should've been added however. @vcunat have CI been adding that tag correctly since eval transitioned to GHA?
