From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.cc-wrapper.gccTests.gcc6Stdenv fails on aarch64 linux
Date: Tue, 30 Jan 2024 16:02:28 +0000
Message-ID: <285016.c1917353499@nixpkgs.nixlore.dev>
In-Reply-To: <285016@nixpkgs.nixlore.dev>
References: <285016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285016#issuecomment-1917353499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: gcc7Stdenv has the same issue, gcc49Stdenv fails in the previous test (checking whether libatomic.so can be linked...) and gcc[8, 13]Stdenv are fine.
