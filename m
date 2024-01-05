From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box2d: 2.3.1 -> 2.4.1
Date: Fri, 05 Jan 2024 19:53:04 +0000
Message-ID: <278856.c1879185713@nixpkgs.nixlore.dev>
In-Reply-To: <278856@nixpkgs.nixlore.dev>
References: <278856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278856#issuecomment-1879185713
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg build fails on aarch64-darwin and x86_64-darwin. Not sure how to fix this:
```
.../source/extern/glfw/src/cocoa_platform.h:30:10: fatal error: 'Carbon/Carbon.h' file not found
#include <Carbon/Carbon.h>
         ^~~~~~~~~~~~~~~~~
```
