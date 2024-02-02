From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clang OpenMP build of openblas and suitesparse
Date: Fri, 02 Feb 2024 17:48:30 +0000
Message-ID: <264194.c1924400222@nixpkgs.nixlore.dev>
In-Reply-To: <264194@nixpkgs.nixlore.dev>
References: <264194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264194#issuecomment-1924400222
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg build is failing because LLVM itself is failing to build there (probably a `staging` issue?).

https://logs.ofborg.org/?key=nixos/nixpkgs.264194&attempt_id=2ac51d6d-0092-49a7-9b73-a134cb39998f

This change should be reasonably benign, so merging it now based on @risicle's feedback above where it worked on `master`.
