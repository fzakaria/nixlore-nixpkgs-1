From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cc-wrapper: relocate proprietary-compiler-specific material
Date: Sat, 20 Jan 2024 04:45:44 +0000
Message-ID: <282220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

PR #275947, which was self-merged without any approvals, inserted functionality specific to a propriteary closed-source compiler (CUDA) into cc-wrapper.

This commit relocates this CUDA-specific functionality into the appropritate place: `cuda-modules`.  Parts had to be disabled in order to make CI pass.

The moved functionality may require this PR in order to reenable it:

- https://github.com/NixOS/nixpkgs/pull/282221

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282220
base-commit: 1fcb965033a0f8d3d783f38721a930ef5dc2ee0b
