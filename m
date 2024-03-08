From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clang unable to find headers of compiler-rt
Date: Fri, 08 Mar 2024 17:22:25 +0000
Message-ID: <294281.c1986103805@nixpkgs.nixlore.dev>
In-Reply-To: <294281@nixpkgs.nixlore.dev>
References: <294281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294281#issuecomment-1986103805
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `tests.cc-wrapper.llvmTests.llvmPackages.clang` build for your nixpkgs revision? If not, please report the used  revision for the test, e.g. in form of `lib.version`.

My inclination is that you have to pass the appropriate `-fsanitize=…` flag to clang for it to make the headers available as is done in the test mentioned above.
