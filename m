From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Aws updates
Date: Wed, 11 Sep 2024 22:44:37 +0000
Message-ID: <340368.c2344831312@nixpkgs.nixlore.dev>
In-Reply-To: <340368@nixpkgs.nixlore.dev>
References: <340368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340368#issuecomment-2344831312
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.nix` on `x86_64-linux` passes.
`aws-sdk-cpp.passthru.tests` on `aarch64-linux` passes.

`aws-sdk-cpp.passthru.tests`  fails on `aarch64-darwin` with a flaky error same error as in https://github.com/NixOS/nixpkgs/issues/340087 which occurs before this PR
