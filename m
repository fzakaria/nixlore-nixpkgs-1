From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 04:24:03 +0000
Message-ID: <338080.r2267651979@nixpkgs.nixlore.dev>
In-Reply-To: <338080@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080#pullrequestreview-2267651979
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Missing dependencies

```
.cache/nixpkgs-review/pr-338080-1 via ❄️  impure (review-shell) 
❯ results/swiftlint/bin/swiftlint 
results/swiftlint/bin/swiftlint: /run/current-system/sw/share/nix-ld/lib/libcurl.so.4: no version information available (required by results/swiftlint/bin/swiftlint)
SourceKittenFramework/library_wrapper.swift:58: Fatal error: Loading libsourcekitdInProc.so failed
Illegal instruction (core dumped)
```
