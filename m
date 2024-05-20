From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclipboard: init at 1.1
Date: Mon, 20 May 2024 15:41:21 +0000
Message-ID: <311224.c2120713122@nixpkgs.nixlore.dev>
In-Reply-To: <311224@nixpkgs.nixlore.dev>
References: <311224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311224#issuecomment-2120713122
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-libclipboard.drv-0/source/src/clipboard_cocoa.c:17:10: fatal error: 'Cocoa/Cocoa.h' file not found
#include <Cocoa/Cocoa.h>
         ^~~~~~~~~~~~~~~
1 error generated.
```
@wegank could you help with this 🥹 Looks like `darwin.apple_sdk.frameworks.Foundation`
