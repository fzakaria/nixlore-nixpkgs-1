From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: disable failing test
Date: Thu, 15 Feb 2024 15:38:03 +0000
Message-ID: <289014.c1946344998@nixpkgs.nixlore.dev>
In-Reply-To: <289014@nixpkgs.nixlore.dev>
References: <289014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289014#issuecomment-1946344998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 289014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- tts
- tts.dist

  16 packages built:

- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
