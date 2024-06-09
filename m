From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmedcon: 0.23.0 -> 0.24.0
Date: Sun, 09 Jun 2024 11:02:07 +0000
Message-ID: <318437.r2106143268@nixpkgs.nixlore.dev>
In-Reply-To: <318437@nixpkgs.nixlore.dev>
References: <318437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318437#pullrequestreview-2106143268
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look OK, starts on both Linux aarch64 and x86_64.

Seems to be suitable for a backport.
```
 in release 0.24.0 @ 24-May-2024 (Gtk+2 & Gtk+3)

DICOM

    basic.c: quickfix for security vulnerability against malicious DICOM files (= buffer overflow) [1] 

(as a workaround the supported element size is now limited to [UINT32_MAX - 4] bytes)

MSYS2

    m-files.c: MdcGetLastPathDelim() correctly handles mixes of /forward/ & \backward\ slashes. 

(bugfix improper filename creations within MSYS2 terminals)

    dicom/log.c: fix similar compile error with gcc-14 related to system header <io.h> conflict: "ljpg/io.h" renamed to "inout.h". 

Gtk+3

    CSS Styling: small improvements in "speedometer" color scheme. Added our personal hundliv color scheme. 


    Oops, the very first CVE-2024-29421 notified by Spike Reply Cyber Security Team 
```

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
