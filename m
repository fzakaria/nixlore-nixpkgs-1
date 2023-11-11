From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: 3.20.0 -> 3.21.0
Date: Sat, 11 Nov 2023 04:27:16 +0000
Message-ID: <266731.c1806673727@nixpkgs.nixlore.dev>
In-Reply-To: <266731@nixpkgs.nixlore.dev>
References: <266731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266731#issuecomment-1806673727
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266731` at dcfd1e86 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- libretranslate
- python310Packages.argos-translate-files
- python310Packages.argostranslate
- python310Packages.ctranslate2
- python310Packages.faster-whisper
- python310Packages.libretranslate
- python310Packages.translatehtml
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.ctranslate2
- python311Packages.faster-whisper
- python311Packages.libretranslate
- python311Packages.translatehtml
- whisper-ctranslate2
- wyoming-faster-whisper

--------

Result of `nixpkgs-review pr 266731` at dcfd1e86 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- libretranslate (python311Packages.libretranslate)
- python310Packages.argos-translate-files
- python310Packages.argostranslate
- python310Packages.ctranslate2
- python310Packages.faster-whisper
- python310Packages.libretranslate
- python310Packages.translatehtml
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.ctranslate2
- python311Packages.faster-whisper
- python311Packages.translatehtml
- whisper-ctranslate2
- wyoming-faster-whisper

  1 package built successfully:

- ctranslate2
