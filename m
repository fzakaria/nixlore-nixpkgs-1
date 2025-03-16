From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: 3.9.1 -> 3.11.1, poselib: init at 2.0.4
Date: Sun, 16 Mar 2025 17:10:04 +0000
Message-ID: <390412.c2727546681@nixpkgs.nixlore.dev>
In-Reply-To: <390412@nixpkgs.nixlore.dev>
References: <390412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390412#issuecomment-2727546681
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ permittedInsecurePackages = [ "freeimage-unstable-2021-11-01" ]; }'`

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

  :x: 1 package failed to build:

- colmap

  :white_check_mark: 1 package built:

- poselib

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- colmap
- poselib

---

`freeimage` error on `x86_64-darwin` because of lack of header pad
```
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
/nix/store/c02v2y65yvrb769i87pfngq4r5l22b22-freeimage-unstable-2021-11-01/lib/libfreeimage-3.19.0.dylib: fixing dylib
error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/c02v2y65yvrb769i87pfngq4r5l22b22-freeimage-unstable-2021-11-01/lib/libfreeimage-3.19.0.dylib (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
```
