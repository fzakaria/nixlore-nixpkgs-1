From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: patch shebang in `.grimblast-wrapped`
Date: Wed, 23 Oct 2024 20:21:53 +0000
Message-ID: <350782.c2433364173@nixpkgs.nixlore.dev>
In-Reply-To: <350782@nixpkgs.nixlore.dev>
References: <350782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350782#issuecomment-2433364173
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So bash in buildInputs will trigger the shebang patching and we don't need to add it to the wrapper? Not too familiar with https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh so sorry for the basic question. I did see https://github.com/NixOS/nixpkgs/blob/5650eb70d1d8971fdbaad27b75912e2016d393e8/pkgs/test/stdenv/patch-shebangs.nix#L6 which mentions what you talked about.
