From: "foxos21" <foxos21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Orca-Slicer 2.2.0 MeshBoolean.cpp
Date: Tue, 29 Oct 2024 20:12:43 +0000
Message-ID: <352078.c2445237037@nixpkgs.nixlore.dev>
In-Reply-To: <352078@nixpkgs.nixlore.dev>
References: <352078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352078#issuecomment-2445237037
X-GitHub-Login: foxos21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonboh 
But without the patch it shows another error i have seen this error before but i never resolved it.

```
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
error: builder for '/nix/store/g03kpmn4x91phh28dl7q1g6pj7b44l7l-orca-slicer-2.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: patchPhase
       > applying patch /nix/store/7jq52w8wjqykpiycbvhy1qkfw9rfr339-0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
       > patching file src/CMakeLists.txt
       > Hunk #1 succeeded at 188 with fuzz 1 (offset 13 lines).
       > applying patch /nix/store/v6c7kmf13nfrjgqyyr2j8m4xz9jf9wnf-meshboolean-const.patch
       > patching file src/libslic3r/MeshBoolean.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
       For full logs, run 'nix-store -l /nix/store/g03kpmn4x91phh28dl7q1g6pj7b44l7l-orca-slicer-2.2.0.drv'.
```
