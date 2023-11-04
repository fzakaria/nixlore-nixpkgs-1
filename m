From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: fix build with clang 16
Date: Sat, 04 Nov 2023 16:48:17 +0000
Message-ID: <265372.c1793493407@nixpkgs.nixlore.dev>
In-Reply-To: <265372@nixpkgs.nixlore.dev>
References: <265372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265372#issuecomment-1793493407
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265372` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- calibre
- dasher
- goxlr-utility
- phonemizer
- phonemizer.dist
- piper-train
- piper-train.dist
- python310Packages.phonemizer
- python310Packages.phonemizer.dist
- python311Packages.phonemizer
- python311Packages.phonemizer.dist
- rhvoice
- tts
- tts.dist
- unbook

  10 packages built:

- espeak (arcanPackages.espeak ,espeak-ng)
- chickenPackages_5.chickenEggs.espeak
- gruut (python311Packages.gruut)
- gruut-ipa (python311Packages.gruut-ipa)
- gruut-ipa.dist (python311Packages.gruut-ipa.dist)
- gruut.dist (python311Packages.gruut.dist)
- python310Packages.gruut
- python310Packages.gruut-ipa
- python310Packages.gruut-ipa.dist
- python310Packages.gruut.dist
