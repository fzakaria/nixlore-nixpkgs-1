From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Drop buildLlvmTools from llvm package derivations
Date: Thu, 28 Nov 2024 21:50:26 +0000
Message-ID: <359967.c2506785352@nixpkgs.nixlore.dev>
In-Reply-To: <359967@nixpkgs.nixlore.dev>
References: <359967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359967#issuecomment-2506785352
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option could be to do a build of just tablegen in its own derivation, for a sort of best of both worlds with the tradeoff :thinking:, but this would also mean a small amount of repeat building for the things which go into tablegen.
