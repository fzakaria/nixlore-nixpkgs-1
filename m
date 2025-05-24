From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: 129-unstable-2024-09-18 -> 134-unstable-2025-04-25
Date: Sat, 24 May 2025 07:12:01 +0000
Message-ID: <410416.c2906533744@nixpkgs.nixlore.dev>
In-Reply-To: <410416@nixpkgs.nixlore.dev>
References: <410416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410416#issuecomment-2906533744
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Have you seen this before:
```
/home/jess/code/ladybird-flake/ladybird/Libraries/LibGfx/PaintingSurface.cpp:13:10: fatal error: gpu/GrBackendSurface.h: No such file or directory
   13 | #include <gpu/GrBackendSurface.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
