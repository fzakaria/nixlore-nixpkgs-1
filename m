From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils (i686-linux)
Date: Thu, 01 Aug 2024 08:40:57 +0000
Message-ID: <329218.c2262386458@nixpkgs.nixlore.dev>
In-Reply-To: <329218@nixpkgs.nixlore.dev>
References: <329218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329218#issuecomment-2262386458
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why you don't get it from a substitute server? It seems to build fine on hydra.

Backtrace breakage looks a bit worrying. Any unusual setup you might have done that could break it?

For me the test passes as `PASS: run-backtrace-native.sh`
