From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddd: 3.3.12 -> 3.4.0
Date: Sun, 25 Aug 2024 00:31:56 +0000
Message-ID: <297360.c2308590200@nixpkgs.nixlore.dev>
In-Reply-To: <297360@nixpkgs.nixlore.dev>
References: <297360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297360#issuecomment-2308590200
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:
```
ddd> fonts.C:60:10: fatal error: fontconfig/fontconfig.h: No such file or directory
ddd>    60 | #include <fontconfig/fontconfig.h>
```
