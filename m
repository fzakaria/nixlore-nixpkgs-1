From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sat, 01 Mar 2025 08:49:32 +0000
Message-ID: <371232.c2692076224@nixpkgs.nixlore.dev>
In-Reply-To: <371232@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#issuecomment-2692076224
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Hi there, I can't reproduce these failures on `aarch64-darwin`. Could you please try again?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371232`

---
### `aarch64-darwin`

  :white_check_mark: 20 packages built:

- androguard (python312Packages.androguard)
- androguard.dist (python312Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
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
