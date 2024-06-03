From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvmPackages_{12,13,14,15,16,17,18,git}.libclang: Build libclang.a
Date: Mon, 03 Jun 2024 04:10:52 +0000
Message-ID: <316785.r2092754861@nixpkgs.nixlore.dev>
In-Reply-To: <316785@nixpkgs.nixlore.dev>
References: <316785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316785#pullrequestreview-2092754861
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. You're going to have to target staging
2. Looking at how we enable `*__BUILD_STATIC` in LLVM, we only need it for `stdenv.hostPlatform.isStatic`.
