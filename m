From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Tue, 04 Mar 2025 19:03:42 +0000
Message-ID: <385849.c2698622657@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#issuecomment-2698622657
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with hydra whether a kiwix-tools breakage was to be expected or not, and saw that [it did not build due to some other build failure](https://hydra.nixos.org/build/290634823). I did not check _what_ that build failure was, which would've prompted me to look more into it, i'll be more attentive going forward :)
