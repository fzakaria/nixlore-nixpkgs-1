From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sat, 01 Mar 2025 22:47:40 +0000
Message-ID: <371232.c2692455009@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2692455009
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371232`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- garble

  :white_check_mark: 17 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jadx
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.androguard
- python313Packages.androguard.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist

  :white_check_mark: 15 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- frida-tools
- frida-tools.dist
- jadx
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.androguard
- python313Packages.androguard.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- fdroidserver
- fdroidserver.dist

  :white_check_mark: 18 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- frida-tools
- frida-tools.dist
- jadx
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.androguard
- python313Packages.androguard.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist
