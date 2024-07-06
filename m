From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 06 Jul 2024 05:24:50 +0000
Message-ID: <289690.c2211649607@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2211649607
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For ffmpeg a patch exist ([`0005-Patch-up-t2h-for-texinfo-7.1.patch`](https://salsa.debian.org/multimedia-team/ffmpeg/-/blob/5a5de39526bd8ff5f3881cc611968062e076d9fe/debian/patches/0005-Patch-up-t2h-for-texinfo-7.1.patch)), @trofi would be able and willing to give that patch a try?

Does not apply to `ffmpeg_4`::

```
ffmpeg> Running phase: patchPhase
ffmpeg> applying patch /nix/store/92a8fs5ab27v7fkvh57rib7jwbmm4fjy-texinfo-7.1.patch
ffmpeg> patching file doc/t2h.pm
ffmpeg> Hunk #3 FAILED at 127.
ffmpeg> Hunk #4 FAILED at 193.
```
