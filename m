From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tree-wide: use `stdenv.cc.libcxx` instead of `libcxx` on Darwin
Date: Tue, 22 Apr 2025 05:39:34 +0000
Message-ID: <399882.c2820128152@nixpkgs.nixlore.dev>
In-Reply-To: <399882@nixpkgs.nixlore.dev>
References: <399882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399882#issuecomment-2820128152
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.cc.libcxx` is `null` on Linux. This causes minor eval failures when attributes evaluated there. Proposed a small tweak as:
- https://github.com/NixOS/nixpkgs/pull/400739
