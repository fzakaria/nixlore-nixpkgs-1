From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Wed, 14 May 2025 01:52:26 +0000
Message-ID: <406716.c2878394193@nixpkgs.nixlore.dev>
In-Reply-To: <406716@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#issuecomment-2878394193
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails due to missing CK:

```
/build/pytorch/aten/src/ATen/../../../third_party/composable_kernel/include/ck/ck.hpp:6:10: fatal error: 'ck/config.h' file not found
    6 | #include "ck/config.h"
      |          ^~~~~~~~~~~~~
```
