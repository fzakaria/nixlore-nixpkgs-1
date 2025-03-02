From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.python3 (aarch64-darwin)
Date: Sun, 02 Mar 2025 09:50:13 +0000
Message-ID: <385670.c2692650194@nixpkgs.nixlore.dev>
In-Reply-To: <385670@nixpkgs.nixlore.dev>
References: <385670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385670#issuecomment-2692650194
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, static builds on darwin are not possible because the standard library is not available statically:
unlike Linux, darwin does not guarantee a stable ABI for system calls.
See https://github.com/NixOS/nixpkgs/issues/214611
