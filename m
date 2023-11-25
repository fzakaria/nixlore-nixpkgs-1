From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Sat, 25 Nov 2023 14:52:04 +0000
Message-ID: <269904.c1826350873@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1826350873
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269904` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.doc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc

  10 packages built:

- emscripten
- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.zlib
- faust
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
