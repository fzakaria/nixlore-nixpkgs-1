From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on RISC-V (RV64GC)
Date: Sun, 26 Jan 2025 04:26:21 +0000
Message-ID: <374456.c2614206186@nixpkgs.nixlore.dev>
In-Reply-To: <374456@nixpkgs.nixlore.dev>
References: <374456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374456#issuecomment-2614206186
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #371908, I applied it to my system and got farther:
```
Failed tests:
out/Release/node /build/node-v22.13.1/test/parallel/test-worker-messaging.js
out/Release/node /build/node-v22.13.1/test/sequential/test-cpu-prof-dir-absolute.js
out/Release/node /build/node-v22.13.1/test/sequential/test-cpu-prof-dir-and-name.js
out/Release/node /build/node-v22.13.1/test/sequential/test-cpu-prof-dir-relative.js
out/Release/node /build/node-v22.13.1/test/sequential/test-cpu-prof-kill.js
make: *** [Makefile:581: test-ci-js] Error 1
```
