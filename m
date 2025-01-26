From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: Fix compilation on Darwin
Date: Sun, 26 Jan 2025 04:51:23 +0000
Message-ID: <376876.c2614211127@nixpkgs.nixlore.dev>
In-Reply-To: <376876@nixpkgs.nixlore.dev>
References: <376876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376876#issuecomment-2614211127
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376876`

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- phonemizer
- phonemizer.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python313Packages.phonemizer
- python313Packages.phonemizer.dist

  :x: 4 packages failed to build:

- python313Packages.gruut
- python313Packages.gruut.dist
- tts
- tts.dist

  :white_check_mark: 16 packages built:

- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak (espeak-ng)
- gruut (python312Packages.gruut)
- gruut-ipa (python312Packages.gruut-ipa)
- gruut-ipa.dist (python312Packages.gruut-ipa.dist)
- gruut.dist (python312Packages.gruut.dist)
- mbrola
- piper-phonemize
- piper-tts
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.gruut-ipa
- python313Packages.gruut-ipa.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
