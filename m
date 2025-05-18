From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.openusd: 25.02a -> 25.05; opensubdiv: fix static target path
Date: Sun, 18 May 2025 04:12:58 +0000
Message-ID: <408041.c2888754638@nixpkgs.nixlore.dev>
In-Reply-To: <408041@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041#issuecomment-2888754638
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408041`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- blender-hip
- openusd
- python312Packages.openusd
- python313Packages.openusd

  :white_check_mark: 5 packages built:

- blender
- blendfarm
- opensubdiv
- opensubdiv.dev
- opensubdiv.static

---
### `aarch64-darwin`

  :white_check_mark: 7 packages built:

- blender
- opensubdiv
- opensubdiv.dev
- opensubdiv.static
- openusd
- python312Packages.openusd
- python313Packages.openusd

---

**Update**:  Likely be an OOM error
