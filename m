From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tbb_2021_11_0: address feedback from #405670
Date: Tue, 13 May 2025 18:32:56 +0000
Message-ID: <406814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406814
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR addresses the feedback from #405670 which I think was merged accidentally.

Specifically, I added `--ignore-whitespace` to `patchFlags` which allowed removing the in-tree patch file in favor of using `fetchpatch` against the upstream PR.

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406814
base-commit: 4f03c4d8bae923dfb64a9da6033ba815aa8d0c1c
