From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policies on large package expressions / patch files / lock files
Date: Sat, 10 May 2025 08:30:09 +0000
Message-ID: <405824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405824
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently not well aligned what file sizes for patch files / nix expressions are acceptable inside nixpkgs. To avoid contraindicative pull request reviews we should come up with guidlines when we want to store patches in tree vs loading them from external sources.

Context: https://github.com/NixOS/nixpkgs/pull/405372#issuecomment-2868573408

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405824
