From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf-lite: 0.12.0 -> 2.0.0
Date: Mon, 16 Jun 2025 11:33:10 +0000
Message-ID: <413451.c2976190827@nixpkgs.nixlore.dev>
In-Reply-To: <413451@nixpkgs.nixlore.dev>
References: <413451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413451#issuecomment-2976190827
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`naja` uses vendored `cpptrace`, which I maintain in nixpkgs.

@eljamm, @OPNA2608 (since you were involved in https://github.com/NixOS/nixpkgs/pull/330385) why this fork is necessary in the first place? `naja` builds fine when switching `libdwarf-lite` to `libdwarf`.
