From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sun, 02 Mar 2025 19:36:09 +0000
Message-ID: <371232.c2692872767@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2692872767
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371232`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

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

  :x: 6 packages failed to build:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx

  :white_check_mark: 14 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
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

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

  :white_check_mark: 17 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.androguard
- python313Packages.androguard.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist
