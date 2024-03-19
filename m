From: "disconn3ct" <disconn3ct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: orca-slicer
Date: Tue, 19 Mar 2024 12:24:09 +0000
Message-ID: <297167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297167
X-GitHub-Login: disconn3ct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *orca-slicer*

### Build log
```
building '/nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca-slicer-1.9.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hzxq57jzxn2kkdai8w6qpgilv0gw3yc1-source
source root is source                                                                                                                                                                  
Running phase: patchPhase                                                                                                                                                              
applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch                                                             
patching file src/CMakeLists.txt                                                                                                                                                       
Hunk #1 succeeded at 179 with fuzz 1 (offset 4 lines).                                                                                                                                 
applying patch /nix/store/v6c7kmf13nfrjgqyyr2j8m4xz9jf9wnf-meshboolean-const.patch
patching file src/libslic3r/MeshBoolean.cpp                                                
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n]                                                                          
Skipping patch.      
1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
error: builder for '/nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca-slicer-1.9.1.drv' failed with exit code 1;
       last 10 log lines:                                                                                                                                                              
       > Running phase: patchPhase
       > applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
       > patching file src/CMakeLists.txt                                                  
       > Hunk #1 succeeded at 179 with fuzz 1 (offset 4 lines).
       > applying patch /nix/store/v6c7kmf13nfrjgqyyr2j8m4xz9jf9wnf-meshboolean-const.patch 
       > patching file src/libslic3r/MeshBoolean.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
       For full logs, run 'nix log /nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca-slicer-1.9.1.drv'.
$ nix log /nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca-slicer-1.9.1.drv                                              143640 ms  Tue 19 Mar 2024 08:19:54 AM EDT
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/lr7xjvgmrn9n2gfjll1zgmb96p4dsc3m-orca
-slicer-1.9.1.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/hzxq57jzxn2kkdai8w6qpgilv0gw3yc1-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
patching file src/CMakeLists.txt
Hunk #1 succeeded at 179 with fuzz 1 (offset 4 lines).
applying patch /nix/store/v6c7kmf13nfrjgqyyr2j8m4xz9jf9wnf-meshboolean-const.patch
patching file src/libslic3r/MeshBoolean.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@zhaofengli @ovlach @pinpox
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297167
