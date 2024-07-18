From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 2.29.6 -> 3.30.1
Date: Thu, 18 Jul 2024 20:24:52 +0000
Message-ID: <328249.c2237498729@nixpkgs.nixlore.dev>
In-Reply-To: <328249@nixpkgs.nixlore.dev>
References: <328249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328249#issuecomment-2237498729
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ℹ️ First build on darwin fails with
```
fatal error: 'SystemConfiguration/SCDynamicStoreCopySpecific.h' file not found
  #include <SystemConfiguration/SCDynamicStoreCopySpecific.h>
```
Could it be that the available `apple_sdk_11_0` is not recent enough to build CMake 3.30.x?
