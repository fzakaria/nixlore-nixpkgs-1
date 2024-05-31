From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OpenJDK with Clang (and for darwin)
Date: Fri, 31 May 2024 09:38:24 +0000
Message-ID: <313213.c2141618484@nixpkgs.nixlore.dev>
In-Reply-To: <313213@nixpkgs.nixlore.dev>
References: <313213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313213#issuecomment-2141618484
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having troubles with some tests, in particular the Gtest subset. Whenever I include the `gtest` dependency in either the `checkInputs` or `nativeCheckInputs` , the linker breaks, saying it doesn't find the libraries listed in `NIX_LDFLAGS`.

This seems more like an issue with Nixpkgs, since it affects both the Clang and the GCC builds, so I think I'll move forward with the rest of the JDKs. All the other 2000+ tests show no issues, so I am confident that the Clang build is working as expected.
