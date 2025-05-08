From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [haskell-updates] haskellPackages: LTS 22.43 -> LTS 23.3; ghc: 9.6.6 -> 9.8.3
Date: Thu, 08 May 2025 21:41:14 +0000
Message-ID: <371195.c2864381020@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195#issuecomment-2864381020
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that 7e2a5a598c4f759c200142d0753215a20647eb65 updated `pandoc` to `3.6` and introduced and `.rst` underscore parsing regression: https://github.com/jgm/pandoc/issues/10828. It looks like versions `3.6.2` to `3.6.4` already have a fix.
