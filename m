From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libassuan: 2.5.7 -> 3.0.2
Date: Sat, 14 Dec 2024 21:41:05 +0000
Message-ID: <364132.c2543352490@nixpkgs.nixlore.dev>
In-Reply-To: <364132@nixpkgs.nixlore.dev>
References: <364132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364132#issuecomment-2543352490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pinentry_mac` fails to build with
```
configure: WARNING: fltk-config is not found
configure:
***
*** You need libassuan to build this program.
*** This library is for example available at
***   ftp://ftp.gnupg.org/gcrypt/libassuan/
*** (at least version 2.1.0 (API 2) is required).
***
configure: error: 
***
*** Required libraries not found. Please consult the above messages
*** and install them before running configure again.
***
```
cc @reckenrode @midchildan
