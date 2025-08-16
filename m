From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Sat, 16 Aug 2025 20:24:20 +0000
Message-ID: <320616.c3193889615@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3193889615
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know it is stale, but new version released: https://github.com/google/highway/releases/tag/1.3.0

Good catch! Updated to `1.3.0`. Did not test on `aarch64-linux` as I don't have it.

UPDATE: ofborg still fails:

> /build/source/hwy/tests/test_util.h:182:19: error: this operation requires the SVE ISA extension
