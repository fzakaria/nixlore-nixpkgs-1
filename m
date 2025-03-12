From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 12 Mar 2025 12:55:00 +0000
Message-ID: <382902.c2717796102@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2717796102
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build error: https://paste.fliegendewurst.eu/jEnz8b

```
error: Invalid manifest (compiled with: ["/nix/store/3zy8cys6ar5m5400928wh69sw2ayg55a-swift-wrapper-5.8/bin/swiftc", "-vfsoverlay", "/build/TemporaryDirectory.tM3i46/vfs.yaml", "-L", "/nix/store/66bzf0bkzbsk8iwk55i89nsxbd112p0w-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/66bzf0bkzbsk8iwk55i89nsxbd112p0w-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-swift-version", "5", "-I", "/nix/store/66bzf0bkzbsk8iwk55i89nsxbd112p0w-swiftpm-5.8/lib/swift/pm/ManifestAPI", "-package-description-version", "5.8.0", "/build/source/swift-crypto/Package.swift", "-o", "/build/TemporaryDirectory.hZJny3/swift-crypto-manifest"])
Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead./build/TemporaryDirectory.hZJny3/swift-crypto-manifest: error while loading shared libraries: libdispatch.so: cannot open shared object file: No such file or directory
```
