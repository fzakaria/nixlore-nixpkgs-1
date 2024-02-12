From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphviz: 9.0.0 -> 10.0.1
Date: Mon, 12 Feb 2024 20:49:14 +0000
Message-ID: <288188.c1939549661@nixpkgs.nixlore.dev>
In-Reply-To: <288188@nixpkgs.nixlore.dev>
References: <288188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288188#issuecomment-1939549661
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me, macos 12 x86_64:
```
In file included from GVTextLayout.m:19:
In file included from ./gvplugin_quartz.h:18:
In file included from /nix/store/ns33cjy120wm6l5g27hsgg0iyc4cb0ds-apple-framework-ApplicationServices/Library/Frameworks/ApplicationServices.framework/Headers/ApplicationServices.h:23:
In file included from /nix/store/j74y27x0rd9xip9kp5skrqc8458my284-apple-framework-CoreServices/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:19:
In file included from /nix/store/35arz20x269wb9fzx4gfmf8h5m5c61pw-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/35arz20x269wb9fzx4gfmf8h5m5c61pw-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:13:
In file included from /nix/store/35arz20x269wb9fzx4gfmf8h5m5c61pw-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:15:
In file included from /nix/store/bj09naxfr523dj1a9namyy39x6ql94cj-Libsystem-1238.60.2/include/dispatch/dispatch.h:48:
/nix/store/bj09naxfr523dj1a9namyy39x6ql94cj-Libsystem-1238.60.2/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
```
