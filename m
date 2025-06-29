From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Sun, 29 Jun 2025 20:25:25 +0000
Message-ID: <365057.c3017074082@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-3017074082
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it is possible we could do better and make this less error‐prone – e.g. expose something `stdenv.hostPlatform.cxxlib == lib.toolchain.cxxlib.libcxx` to compare against, or `lib.toolchain.isLibcxx stdenv.hostPlatform`.

100% agree on this
