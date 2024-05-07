From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_14.llvm [armv7l-linux]
Date: Tue, 07 May 2024 16:09:25 +0000
Message-ID: <309878.c2098819368@nixpkgs.nixlore.dev>
In-Reply-To: <309878@nixpkgs.nixlore.dev>
References: <309878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309878#issuecomment-2098819368
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doCheck = !stdenv.isAarch32;` in `llvm` package should be fine I guess
