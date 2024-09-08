From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: build using ninja to fix `gcc-14` compatibility
Date: Sun, 08 Sep 2024 05:00:54 +0000
Message-ID: <340013.c2336548134@nixpkgs.nixlore.dev>
In-Reply-To: <340013@nixpkgs.nixlore.dev>
References: <340013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340013#issuecomment-2336548134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the darwin build seems bad anyway.  If I add ninja locally, it fails on `#include <algorithm>`:
```
source/include/vulkan/vulkan.hpp:11:10: fatal error: 'algorithm' file not found
```
