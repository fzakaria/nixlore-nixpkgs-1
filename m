From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Tue, 05 Mar 2024 06:48:32 +0000
Message-ID: <293032.c1978070180@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-1978070180
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a Swift version mismatch on the x86_64 build:
```
this SDK is not supported by the compiler (the SDK is built with
'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)'
while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)').
Please select a toolchain which matches the SDK.
```

Does this sound familiar in the context of OfBorg to anyone?
