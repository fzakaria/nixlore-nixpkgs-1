From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grimblast: patch shebang in `.grimblast-wrapped`
Date: Wed, 23 Oct 2024 20:18:58 +0000
Message-ID: <350782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350782
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps` is used so `bash` is not in `buildInputs` just because it's in
`common-path.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350782
base-commit: 2399b23c803b538dffb6ef5cfc6f915fae7c7a1e
