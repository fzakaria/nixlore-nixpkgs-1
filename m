From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.compiler-rt: fix darwin patch
Date: Thu, 25 Jul 2024 04:44:47 +0000
Message-ID: <329796.c2249380874@nixpkgs.nixlore.dev>
In-Reply-To: <329796@nixpkgs.nixlore.dev>
References: <329796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329796#issuecomment-2249380874
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329796` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tests.cc-wrapper.supported

  2 packages built:

- tests.cc-wrapper.llvmTests.llvmPackages_git.clang
- tests.cc-wrapper.llvmTests.llvmPackages_git.libcxx
