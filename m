From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jecec-rtorrent
Date: Mon, 06 Jan 2025 18:41:33 +0000
Message-ID: <371518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371518
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jesec-libtorrent` (a part of `jesec-rtorrent`) fails to build on master: 

```
/build/source/include/torrent/utils/allocators.h:61:21: error: 'posix_memalign' was not declared in this scope, and no declarations were found by argument-dependent lookup at the point of instantiation
   61 |       posix_memalign((void**)&ptr, LT_SMP_CACHE_BYTES, size);
      |       ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371518
