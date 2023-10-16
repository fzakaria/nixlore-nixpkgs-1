From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erofs-utils 1.7 is broken
Date: Mon, 16 Oct 2023 11:39:57 +0000
Message-ID: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

erofs-utils is broken since 1.7.

### Steps To Reproduce

Build an filesystem image with erofs-utils 1.7 and try to access file on from a running VM.

### Expected behavior

Accessing files from a filesystem image created with erofs-utils should work.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

This was reported first in https://github.com/NixOS/nixpkgs/pull/256937

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261394
