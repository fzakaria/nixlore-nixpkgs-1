From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Wed, 28 Feb 2024 05:42:33 +0000
Message-ID: <273555.c1968275048@nixpkgs.nixlore.dev>
In-Reply-To: <273555@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#issuecomment-1968275048
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273555` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- freecad-realthunder

Posted the log of what exactly failed
```
[1/0/2 built] building freecad-realthunder-2023.01.31 (buildPhase): [140/4213] Building C
error: builder for '/nix/store/5wwi09s1m2w6ij9h6qgnnan6d6cy3byf-freecad-realthunder-2023.01.31.drv' failed with exit code 1;
       last 10 log lines:
       >                  from /nix/store/05767xjnsmvx6k9bf734xklvp7qnfahv-opencascade-occt-7.6.2/include/opencascade/NCollection_DefineSequence.hxx:24,
       >                  from /build/source/src/3rdParty/salomesmesh/inc/SMESH_TypeDefs.hxx:188,
       >                  from /build/source/src/3rdParty/salomesmesh/inc/SMESH_ProxyMesh.hxx:31:
       > /nix/store/05767xjnsmvx6k9bf734xklvp7qnfahv-opencascade-occt-7.6.2/include/opencascade/NCollection_StlIterator.hxx:30:15: warning: 'template<class _Category, class _Tp, class _Distance, class _Pointer, class _Reference> struct std::iterator' is deprecated [-Wdeprecated-declarations]
       >    30 |   public std::iterator<Category, ItemType, ptrdiff_t,
       >       |               ^~~~~~~~
       > /nix/store/6bksvyqw0fz0s64a62b56xyiswxb40il-gfortran-13.2.0/include/c++/13.2.0/bits/stl_iterator_base_types.h:127:34: note: declared here
       >   127 |     struct _GLIBCXX17_DEPRECATED iterator
       >       |                                  ^~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/5wwi09s1m2w6ij9h6qgnnan6d6cy3byf-freecad-realthunder-2023.01.31.drv'.
error: 1 dependencies of derivation '/nix/store/wrl9r8h55invzhxcmvd300wcmc4vnfmh-review-shell.drv' failed to build
```
