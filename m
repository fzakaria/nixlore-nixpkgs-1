From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Sun, 27 Oct 2024 10:57:25 +0000
Message-ID: <348045.c2439966510@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2439966510
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 348045` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sioyek

Failing with:
```
  In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:52:
* /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
  typedef natural_t OSAsyncReference[kOSAsyncRefCount] __kernel_ptr_semantics;
```
Currently at NixCon I might have time later to have a closer l👀k…
