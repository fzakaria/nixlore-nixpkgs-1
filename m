From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Sat, 22 Mar 2025 13:56:20 +0000
Message-ID: <390412.c2745278302@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#issuecomment-2745278302
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased since the freeimage PR https://github.com/NixOS/nixpkgs/pull/369766 is merged. All OK?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ permittedInsecurePackages = [ "freeimage-3.18.0-unstable-2024-04-18" ]; }'`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- colmap
- colmapWithCuda
- poselib

### `aarch64-linux`

  :white_check_mark: 3 packages built:

- colmap
- colmapWithCuda
- poselib

### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- colmap
- poselib

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- colmap
- poselib
