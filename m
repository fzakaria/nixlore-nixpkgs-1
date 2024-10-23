From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: patch shebang in `.grimblast-wrapped`
Date: Wed, 23 Oct 2024 20:42:02 +0000
Message-ID: <350782.c2433413507@nixpkgs.nixlore.dev>
In-Reply-To: <350782@nixpkgs.nixlore.dev>
References: <350782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350782#issuecomment-2433413507
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/5650eb70d1d8971fdbaad27b75912e2016d393e8/pkgs/test/stdenv/patch-shebangs.nix#L6

IIRC That's a workaround I did so the tests will have a smaller dependency tree and be faster to build
I probably should just add `stdenv.shellPackage` to `buildInputs`
