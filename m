From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gui: 0.30.0 -> 0.31.1
Date: Sat, 01 Jun 2024 15:34:54 +0000
Message-ID: <316137.c2143489807@nixpkgs.nixlore.dev>
In-Reply-To: <316137@nixpkgs.nixlore.dev>
References: <316137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316137#issuecomment-2143489807
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be merged together with libs-back 0.31 to work:

```
2024-06-01 17:32:59.629 Gorm[273909:273909] Did not find correct version of backend (libgnustep-back-031.bundle), falling back to std (libgnustep-back.bundle).
2024-06-01 17:32:59.630 Gorm[273909:273909] NSApplication.m:306  Assertion failed in BOOL initialize_gnustep_backend(void).  Unable to find backend back
Throwing 0x5636e09e7f78, in flight exception: (nil)
Exception caught by C++: 0
results/gnustep.gorm/bin/Gorm: Uncaught exception NSInternalInconsistencyException, reason: NSApplication.m:306  Assertion failed in BOOL initialize_gnustep_backend(void).  Unable to find backend back
```
