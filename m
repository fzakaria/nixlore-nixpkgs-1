From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.yara-python: 4.3.1 -> 4.4.0
Date: Fri, 26 Jan 2024 03:41:57 +0000
Message-ID: <283914.c1911429899@nixpkgs.nixlore.dev>
In-Reply-To: <283914@nixpkgs.nixlore.dev>
References: <283914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283914#issuecomment-1911429899
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283914` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.karton-yaramatcher
- python312Packages.karton-yaramatcher.dist

  8 packages failed to build:

- acquire (python311Packages.acquire)
- acquire.dist (python311Packages.acquire.dist)
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.dissect-target.dist
- python311Packages.dissect.dist
- python312Packages.malduck
- python312Packages.malduck.dist

  20 packages built:

- apkid
- apkid.dist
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
- python312Packages.yara-python
- python312Packages.yara-python.dist
- stacs
- stacs.dist
- volatility3
- volatility3.dist
- yaralyzer
- yaralyzer.dist

All failures are present on master.
