From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara-python: 4.4.0 -> 4.5.0
Date: Sat, 02 Mar 2024 15:03:13 +0000
Message-ID: <292802.c1974823713@nixpkgs.nixlore.dev>
In-Reply-To: <292802@nixpkgs.nixlore.dev>
References: <292802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292802#issuecomment-1974823713
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292802` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python312Packages.acquire
- python312Packages.acquire.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.malduck
- python312Packages.malduck.dist

  30 packages built:

- acquire (python311Packages.acquire)
- acquire.dist (python311Packages.acquire.dist)
- apkid
- apkid.dist
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.dissect-target.dist
- python311Packages.dissect.dist
- python311Packages.karton-autoit-ripper
- python311Packages.karton-autoit-ripper.dist
- python311Packages.karton-config-extractor
- python311Packages.karton-config-extractor.dist
- python311Packages.karton-yaramatcher
- python311Packages.karton-yaramatcher.dist
- python311Packages.malduck
- python311Packages.malduck.dist
- python311Packages.yara-python
- python311Packages.yara-python.dist
- python312Packages.dissect-target
- python312Packages.dissect-target.dist
- python312Packages.karton-yaramatcher
- python312Packages.karton-yaramatcher.dist
- python312Packages.yara-python
- python312Packages.yara-python.dist
- stacs
- stacs.dist
- volatility3
- volatility3.dist
- yaralyzer
- yaralyzer.dist
