From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Wed, 11 Jun 2025 20:27:22 +0000
Message-ID: <415892.c2964058906@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2964058906
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If things don't work with `__structuredAttrs` enabled, then I assume the bug is that `mkShell` doesn't properly handle `__structedAttrs`. No reason to close this as the code likely should come from nixpkgs anyway, not nix.
