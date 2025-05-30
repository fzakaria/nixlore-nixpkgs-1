From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Fri, 30 May 2025 21:34:44 +0000
Message-ID: <343210.c2923547340@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2923547340
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on updating Swift. I have Swift 6.1.1 building using the LLVM infrastructure in nixpkgs. I also have a replacement for swiftpm2nix and removed the wrapper.

Updating to Swift 6.1 requires https://github.com/NixOS/nixpkgs/pull/407738 because it uses the compiler-rt from the Clang that build it. I could land Swift 5.10.1 earlier, but Swift 6.1 would have to wait. Note that since this is a rewrite, I haven’t actually gotten to Linux support yet. It will support Linux, but I’m writing it for Darwin first, which is arguably the more important platform in this case.
