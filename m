From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4.passthru.tests: dynamic loader failures on aarch64-darwin
Date: Mon, 26 Feb 2024 10:33:20 +0000
Message-ID: <291543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291543
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```

       >   Reason: tried: '/usr/local/lib/libopencv_calib3d.409.dylib' (no such file), '/usr/lib/libopencv_calib3d.409.dylib' (no such file, not in dyld cache)

```

https://github.com/NixOS/nixpkgs/pull/289994#discussion_r1501916379

(unless the action times out, we'll see the full log later at https://logs.ofborg.org/?key=nixos/nixpkgs.289994)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291543
