From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 19:47:33 +0000
Message-ID: <362637.c2675410674@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2675410674
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
macbruno@MacBookAir bin % otool -L rsession
rsession:
	/System/Library/Frameworks/AppKit.framework/Versions/C/AppKit (compatibility version 45.0.0, current version 2022.44.149)
	/System/Library/Frameworks/ApplicationServices.framework/Versions/A/ApplicationServices (compatibility version 1.0.0, current version 54.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1775.118.101)
	/System/Library/Frameworks/Foundation.framework/Versions/C/Foundation (compatibility version 300.0.0, current version 1775.118.101)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 59754.100.106)
	/usr/lib/libbsm.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_chrono.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_date_time.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_filesystem.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_atomic.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_iostreams.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_program_options.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_random.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_regex.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_system.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/sclps4dydfixafi0ycl1j83jiar8ppy1-boost-1.86.0/lib/libboost_thread.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/qwrfb4sa49j8vgmy1cwjp2lfxbvjnw93-soci-4.0.2/lib/libsoci_sqlite3.4.0.dylib (compatibility version 4.0.0, current version 4.0.2)
	/nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.0.dylib (compatibility version 9.0.0, current version 9.6.0)
	/nix/store/qwrfb4sa49j8vgmy1cwjp2lfxbvjnw93-soci-4.0.2/lib/libsoci_core.4.0.dylib (compatibility version 4.0.0, current version 4.0.2)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
	/nix/store/hzq48n4hmcwsgccab7djxxxj2m8h4cxb-zlib-1.3.1/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.1)
	/System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices (compatibility version 1.0.0, current version 1122.33.0)
	/nix/store/xyyrhzi79jag316qbydnfh4sxm6bw95r-openssl-3.3.2/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/xyyrhzi79jag316qbydnfh4sxm6bw95r-openssl-3.3.2/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/nay4rncz32b14y7z26hh9xc332sbw9x8-yaml-cpp-0.8.0/lib/libyaml-cpp.0.8.dylib (compatibility version 0.8.0, current version 0.8.0)
	/nix/store/ad9j570pg9i32id8li4f6sibg2mjghi6-libcxx-19.1.7/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libobjc.A.dylib (compatibility version 1.0.0, current version 228.0.0)
```
