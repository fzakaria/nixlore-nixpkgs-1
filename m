From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf-lite: 0.12.0 -> 2.0.0
Date: Mon, 16 Jun 2025 11:45:59 +0000
Message-ID: <413451.c2976234543@nixpkgs.nixlore.dev>
In-Reply-To: <413451@nixpkgs.nixlore.dev>
References: <413451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413451#issuecomment-2976234543
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eljamm, @OPNA2608 (since you were involved in #330385) why this fork is necessary in the first place? `naja` builds fine when switching `libdwarf-lite` to `libdwarf`.

At the time, building `naja` with `libdwarf` didn't work for me, so I had to also package `libdwarf-lite`, which did. Since this is no longer the case, we can just drop `libdwarf-lite` as no other program needs it.

> `naja` uses vendored `cpptrace`, which I maintain in nixpkgs.

Then I guess we can drop `libdwarf` as a dependency, right?
