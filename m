From: "cfergeau" <cfergeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: init at 0.5.0
Date: Fri, 26 Apr 2024 14:30:11 +0000
Message-ID: <306438.c2079510487@nixpkgs.nixlore.dev>
In-Reply-To: <306438@nixpkgs.nixlore.dev>
References: <306438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306438#issuecomment-2079510487
X-GitHub-Login: cfergeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should return:
```
% codesign -dv --entitlements - $(which vfkit)

Executable=/usr/local/bin/vfkit
Identifier=vfkit-arm64-55554944d6cf2e8494f7355d8afc1af5531eef5c
Format=Mach-O universal (x86_64 arm64)
CodeDirectory v=20400 size=129517 flags=0x2(adhoc) hashes=4036+7 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
[Dict]
	[Key] com.apple.security.network.client
	[Value]
		[Bool] true
	[Key] com.apple.security.network.server
	[Value]
		[Bool] true
	[Key] com.apple.security.virtualization
	[Value]
		[Bool] true
```
