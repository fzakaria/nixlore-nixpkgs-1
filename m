From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Mon, 28 Jul 2025 19:37:00 +0000
Message-ID: <265121.c3129013692@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-3129013692
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8845a9ba586fe957904ef5a2b3f68dc7b06c4774/doc/stdenv/cross-compilation.chapter.md#what-if-my-packages-build-system-needs-to-build-a-c-program-to-be-run-under-the-build-environment-cross-qa-build-c-program-in-build-environment
