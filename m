From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Thu, 18 Sep 2025 05:38:00 +0000
Message-ID: <409265.c3305499976@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3305499976
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn’t appear to be necessary for Darwin – should we undo it there?

@emilazy  Per the diff, if `haveLibc` is always true on Darwin, it should not have any effect on Darwin, no? Can you help me parse your comment? I guess this leads to @alyssais's comment.
