From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embree: 4.3.3 -> 4.4.0
Date: Sat, 26 Apr 2025 03:17:58 +0000
Message-ID: <401927.c2831792349@nixpkgs.nixlore.dev>
In-Reply-To: <401927@nixpkgs.nixlore.dev>
References: <401927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401927#issuecomment-2831792349
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401927`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- blender
- blender-hip
- blendfarm
- python312Packages.openusd
- python313Packages.openusd

  :white_check_mark: 5 packages built:

- embree
- meshlab
- meshlab-unstable
- openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- blender

  :white_check_mark: 4 packages built:

- embree
- openusd
- python312Packages.openusd
- python313Packages.openusd

---

**Updated**: likely an OOM error:
```
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
```
I can build `python3Packages.openusd` manually.
