From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 3.1.50 -> 3.1.51
Date: Tue, 19 Dec 2023 20:56:34 +0000
Message-ID: <275491.c1863460724@nixpkgs.nixlore.dev>
In-Reply-To: <275491@nixpkgs.nixlore.dev>
References: <275491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275491#issuecomment-1863460724
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275491` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  7 packages built:

- emscripten
- faust
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
