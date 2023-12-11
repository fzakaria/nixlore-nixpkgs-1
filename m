From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Mon, 11 Dec 2023 18:33:52 +0000
Message-ID: <269904.c1850658333@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1850658333
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269904` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- emscriptenPackages.zlib

  12 packages built:

- emscripten
- faust
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- lld_17
- lld_17.dev
- lld_17.lib
- llvmPackages_17.bintools (llvmPackages_17.bintoolsNoLibc)
- llvmPackages_17.bintools-unwrapped
