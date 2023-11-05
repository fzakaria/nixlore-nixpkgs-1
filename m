From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system option internal does not propagate type submodule
Date: Sun, 05 Nov 2023 01:02:27 +0000
Message-ID: <265550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When an option is marked as internal than this does not propagate into types submodule leading to unexpected results on search.nixos.org

### Steps To Reproduce
Steps to reproduce the behavior:
1. open https://search.nixos.org/options?query=boot.specialFileSystems
2. wonder why ``boot.specialFileSystems`` is missing
3. discover that it is marked internal https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/filesystems.nix#L258 but not it's type submodule https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/filesystems.nix#L30

### Expected behavior
internal should propagate into submodules.

### Screenshots
-

### Additional context
-

### Notify maintainers

@roberth 

### Metadata
-

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265550
