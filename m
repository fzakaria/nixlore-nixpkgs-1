From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 09:12:40 +0000
Message-ID: <338080.c2317105194@nixpkgs.nixlore.dev>
In-Reply-To: <338080@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080#issuecomment-2317105194
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing dependencies
> 
> ```
> .cache/nixpkgs-review/pr-338080-1 via ❄️  impure (review-shell) 
> ❯ results/swiftlint/bin/swiftlint 
> results/swiftlint/bin/swiftlint: /run/current-system/sw/share/nix-ld/lib/libcurl.so.4: no version information available (required by results/swiftlint/bin/swiftlint)
> SourceKittenFramework/library_wrapper.swift:58: Fatal error: Loading libsourcekitdInProc.so failed
> Illegal instruction (core dumped)
> ```

Oh just checked that swiftlint requires swift 5.9 and nixpkgs only have 5.8 and I checked on my machine which I don't use swift from nixpkgs. I'm closing the PR since it won't be able to get it work.
