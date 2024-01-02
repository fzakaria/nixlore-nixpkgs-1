From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix missing ipv6 support
Date: Tue, 02 Jan 2024 07:22:17 +0000
Message-ID: <278216.r1800025282@nixpkgs.nixlore.dev>
In-Reply-To: <278216@nixpkgs.nixlore.dev>
References: <278216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278216#pullrequestreview-1800025282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM -- built on x64 linux and darwin. verified IPv6 support is enabled.
```console
./result/bin/rsync --version                                                                                                           ~/src/nix.1
rsync  version 3.2.7  protocol version 31
Copyright (C) 1996-2022 by Andrew Tridgell, Wayne Davison, and others.
Web site: https://rsync.samba.org/
Capabilities:
    64-bit files, 64-bit inums, 64-bit timestamps, 64-bit long ints,
    socketpairs, symlinks, symtimes, hardlinks, hardlink-specials,
    hardlink-symlinks, IPv6, atimes, batchfiles, inplace, append, ACLs,
    xattrs, optional secluded-args, iconv, no prealloc, stop-at, crtimes
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
