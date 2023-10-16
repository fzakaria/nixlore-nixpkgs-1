From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib, espeak-ng: fix darwin builds
Date: Mon, 16 Oct 2023 15:18:07 +0000
Message-ID: <261272.c1764722340@nixpkgs.nixlore.dev>
In-Reply-To: <261272@nixpkgs.nixlore.dev>
References: <261272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261272#issuecomment-1764722340
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261272` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- arcanPackages.arcan
- arcanPackages.xarcan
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

  15 packages built:

- espeak (arcanPackages.espeak ,espeak-ng)
- chickenPackages_5.chickenEggs.espeak
- gruut (python310Packages.gruut)
- gruut-ipa (python310Packages.gruut-ipa)
- gruut-ipa.dist (python310Packages.gruut-ipa.dist)
- gruut.dist (python310Packages.gruut.dist)
- pcaudiolib
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python311Packages.gruut
- python311Packages.gruut-ipa
- python311Packages.gruut-ipa.dist
- python311Packages.gruut.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
