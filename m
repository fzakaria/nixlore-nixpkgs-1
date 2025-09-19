From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Fri, 19 Sep 2025 22:13:22 +0000
Message-ID: <343210.c3313995590@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3313995590
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 6.2 restores the C++ bootstrap path, which should make updating easier. There is an effort underway by @Samasaur1 to update Swift to 5.10.1, which will be needed to drop older SDKs (12.3, 13.3, and 13.3) and increase the minimum supported version to 14.0. 

See https://discourse.nixos.org/t/swift-6-coming-soon/55447/17 for my current status. My availability has been limited over the last few months, which has unfortunately impacted my ability to work on this stuff. I’m planning to target Swift 6.2 for post-25.11.
