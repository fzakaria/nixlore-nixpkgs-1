From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: 71 -> 72
Date: Sun, 08 Jun 2025 07:44:38 +0000
Message-ID: <413321.c2953687138@nixpkgs.nixlore.dev>
In-Reply-To: <413321@nixpkgs.nixlore.dev>
References: <413321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413321#issuecomment-2953687138
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the first error seems to be:
```
src/cython/vapoursynth.c:904:64: error: invalid use of incomplete typedef ‘PyTypeObject’ {aka ‘struct _typeobject’}
  904 |   #define __Pyx_PyType_GetSlot(type, name, func_ctype)  ((type)->name)
      |                                                                ^~
```
I'm have no idea what the issue is.
