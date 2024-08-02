From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils (i686-linux)
Date: Fri, 02 Aug 2024 06:16:10 +0000
Message-ID: <329218.c2264642084@nixpkgs.nixlore.dev>
In-Reply-To: <329218@nixpkgs.nixlore.dev>
References: <329218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329218#issuecomment-2264642084
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, disabling `vdso` would do it. Might also be worthwhile reporting test failures to `elfutils` upstream. I think it's reasonable to expect tests to Just Work both with and without `vdso` presence (even if it causes some performance degradation on real use cases).
