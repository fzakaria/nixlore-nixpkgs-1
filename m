From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add darwin support for gotraceui
Date: Sat, 18 May 2024 17:55:04 +0000
Message-ID: <312663.c2118901331@nixpkgs.nixlore.dev>
In-Reply-To: <312663@nixpkgs.nixlore.dev>
References: <312663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312663#issuecomment-2118901331
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I have no way of testing this. I only know that Gio's (the UI library we use) flake specifies

```
darwin.apple_sdk_11_0.frameworks.Foundation
darwin.apple_sdk_11_0.frameworks.Metal
darwin.apple_sdk_11_0.frameworks.QuartzCore
darwin.apple_sdk_11_0.frameworks.AppKit
darwin.apple_sdk_11_0.MacOSX-SDK
```
