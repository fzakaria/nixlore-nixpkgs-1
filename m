From: "mslxl" <mslxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpeditor: file desktop exec path
Date: Tue, 09 Jul 2024 03:55:22 +0000
Message-ID: <325725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325725
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The original path `/usr/bin/cpeditor` is not exists under nix, it was placed in `$out/bin/` folder. The change remove absolute path according to #308324

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325725
base-commit: 4495fc33866ebf69e9bd42f760a83be5e4a96e72
