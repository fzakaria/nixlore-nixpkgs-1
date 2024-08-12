From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libwebp: install cmake files
Date: Mon, 12 Aug 2024 14:29:27 +0000
Message-ID: <334148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334148
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package `ladybird` requires a webp cmake config file. `libwebp` installs its cmake config **only when built with cmake**. Unfortunately switching from configure/make to cmake seems complex or impossible due to the mismatched configure options.

In the meantime [I can patch one in](https://github.com/NixOS/nixpkgs/pull/334149/files#diff-8221d45aaad1c84b8cd381e1c5bdb706c961726b09b5a9ce6b1ab99881218e7eR83).

@ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334148
