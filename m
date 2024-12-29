From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dekko: init at 0.4.1
Date: Sun, 29 Dec 2024 17:28:27 +0000
Message-ID: <369062.c2564790165@nixpkgs.nixlore.dev>
In-Reply-To: <369062@nixpkgs.nixlore.dev>
References: <369062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369062#issuecomment-2564790165
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a missing file :(

```
       > CMake Error at upstream/quick-flux/CMakeLists.txt:65 (add_library):
       >   Cannot find source file:
       >
       >     /build/source/upstream/quick-flux/quickflux/qfapplistener.cpp
       >
       >   Tried extensions .c .C .c++ .cc .cpp .cxx .cu .mpp .m .M .mm .ixx .cppm
       >   .ccm .cxxm .c++m .h .hh .h++ .hm .hpp .hxx .in .txx .f .F .for .f77 .f90
       >   .f95 .f03 .hip .ispc
```
