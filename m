From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Tue, 03 Feb 2026 15:13:34 +0000
Message-ID: <343210.c3841931190@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3841931190
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try updating your branch. It took several iterations to get things building again after I tore out `mkSwiftPackage`. `swiftpmHook` and `fetchSwiftPMDeps` should work now. I was able to build `swift-docc` with them.

Edit: It looks like there’s a problem with Swift Testing, so it got most of the way there. I thought it built …. 🤔
