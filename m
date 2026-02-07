From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sat, 07 Feb 2026 05:01:06 +0000
Message-ID: <343210.c3863594692@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3863594692
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cause without `buildInputs` I'm getting:
```
error: builder for '/nix/store/4d62jyajr7rajw2n0f2miax3a7d5nl5l-aerospace-0.20.0-Beta.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: buildPhase
       > SwiftPM flags: -j 8 -c release -Xswiftc -module-cache-path -Xswiftc /nix/var/nix/builds/nix-build-aerospace-0.20.0-Beta.drv-1/b/module-cache -Xswiftc -I -Xswiftc /nix/store/a33rvsck6wrbj1djnx9qk757dn8cgdq8-swift-corelibs-xctest-6.2.3/lib/swift/macosx -Xswiftc -I -Xswiftc /nix/store/ndasjk9qd4akcnlnlgz2gdv9ph74z4dr-swift-testing-6.2.3-dev/lib/swift/macosx/testing -Xswiftc -I -Xswiftc /nix/store/zqsmh9l6bc1wfgmaqjkwn0gxdjhqd4qg-stdlib-6.2.3-dev/lib/swift/macosx -Xswiftc -I -Xswiftc /nix/store/a33rvsck6wrbj1djnx9qk757dn8cgdq8-swift-corelibs-xctest-6.2.3/lib/swift/macosx -Xswiftc -I -Xswiftc /nix/store/ndasjk9qd4akcnlnlgz2gdv9ph74z4dr-swift-testing-6.2.3-dev/lib/swift/macosx/testing -Xswiftc -I -Xswiftc /nix/store/zqsmh9l6bc1wfgmaqjkwn0gxdjhqd4qg-stdlib-6.2.3-dev/lib/swift/macosx
       > warning: /var/empty/Library/org.swift.swiftpm/configuration is not accessible or not writable, disabling user-level cache features.
       > warning: /var/empty/Library/org.swift.swiftpm/security is not accessible or not writable, disabling user-level cache features.
       > warning: 'source': Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > warning: dependency 'swift-collections' was being edited but is missing; falling back to original checkout
       > warning: dependency 'antlr4' was being edited but is missing; falling back to original checkout
       > warning: dependency 'issoundadditions' was being edited but is missing; falling back to original checkout
       > warning: dependency 'tomlkit' was being edited but is missing; falling back to original checkout
       > warning: 'shellparsergenerated': Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > Fetching https://github.com/apple/swift-collections
       > Fetching https://github.com/LebJe/TOMLKit
       > Fetching https://github.com/InerziaSoft/ISSoundAdditions
       > Fetching https://github.com/antlr/antlr4
       > warning: 'antlr4': skipping cache due to an error: Failed to clone repository https://github.com/antlr/antlr4:
       > warning: 'issoundadditions': skipping cache due to an error: Failed to clone repository https://github.com/InerziaSoft/ISSoundAdditions:
       > warning: 'swift-collections': skipping cache due to an error: Failed to clone repository https://github.com/apple/swift-collections:
       > warning: 'tomlkit': skipping cache due to an error: Failed to clone repository https://github.com/LebJe/TOMLKit:
       > Fetching https://github.com/LebJe/TOMLKit.git
       > Fetching https://github.com/apple/swift-collections.git
       > Fetching https://github.com/InerziaSoft/ISSoundAdditions.git
       > warning: 'tomlkit': skipping cache due to an error: Failed to clone repository https://github.com/LebJe/TOMLKit.git:
       > warning: 'issoundadditions': skipping cache due to an error: Failed to clone repository https://github.com/InerziaSoft/ISSoundAdditions.git:
       > warning: 'swift-collections': skipping cache due to an error: Failed to clone repository https://github.com/apple/swift-collections.git:
       > error: Failed to clone repository https://github.com/antlr/antlr4:
       For full logs, run 'nix log /nix/store/4d62jyajr7rajw2n0f2miax3a7d5nl5l-aerospace-0.20.0-Beta.drv'.
```
