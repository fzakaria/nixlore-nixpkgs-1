From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Tue, 03 Feb 2026 12:43:52 +0000
Message-ID: <343210.c3841096029@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3841096029
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I just tried to do this with your update but I'm getting build errors in the swift toolchain. Not sure what's happening here tbh. A bit surprising since it had built cleanly before... Ah, I can see you have been jumping through hoops to make Swift Build find `SWBBuildServiceBundle`. Not sure whether your substitutions on `Sources/SwiftBuild/SWBBuildServiceConnection.swift` were performed in my build.
