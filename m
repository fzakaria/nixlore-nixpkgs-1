From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg: remove legacy DDX
Date: Thu, 26 Sep 2024 08:24:10 +0000
Message-ID: <344600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344600
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GPU-specific DDX such as `intel` or `amdgpu` are redundant with the generic modesetting DDX and can cause issues such as https://github.com/NixOS/nixpkgs/issues/342763.

We should remove these for 25.05 or perhaps even sooner.

What still needs to be discussed is that these GPU-specific DDX have options that are not present in the modesetting DDX. For instance, the amdgpu DDX has the `TearFree` option while modesetting does not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344600
