From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] needle: init at 0.24.0
Date: Fri, 21 Jun 2024 04:39:43 +0000
Message-ID: <319384.c2181986278@nixpkgs.nixlore.dev>
In-Reply-To: <319384@nixpkgs.nixlore.dev>
References: <319384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319384#issuecomment-2181986278
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs from ofborg:

```
/nix/store/j3hs11ssb9hsfywjbdbss82iihhffiwm-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:4:8: error: failed to build module 'Combine'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import Combine
```
