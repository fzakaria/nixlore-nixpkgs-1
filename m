From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Sat, 30 Nov 2024 22:33:16 +0000
Message-ID: <343743.c2509411934@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2509411934
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 343743`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- faust
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

  :white_check_mark: 17 packages built:

- binaryen
- emscripten
- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.zlib
- pagefind
- python311Packages.rerun-sdk
- python311Packages.rerun-sdk.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- rerun
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- teleport_15.client
- tinygo
- vlang
