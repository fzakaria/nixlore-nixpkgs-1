From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sun, 03 Nov 2024 20:28:37 +0000
Message-ID: <343210.c2453566920@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2453566920
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking my Discourse post here: https://discourse.nixos.org/t/swift-6-coming-soon/55447/3.

There’s a bootstrapping issue with Swift 6. We really don’t want to use their build scripts, either, as the current build is insufficiently factored already; having an entire LLVM build that we have to maintain and patch separately in the same derivation as the Swift compiler is a huge source of maintenance hassle and wasted build time. We should ideally be looking at splitting it up more if possible.

I’m hoping we can have Swift 6 working and building successfully on Hydra for 25.05, though! It’s great to see some preliminary work in that direction and if anyone is interested in cleaning up the Swift derivation then it’d be great to chat in the Matrix room.
