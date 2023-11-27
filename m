From: "mtzanidakis" <mtzanidakis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups-brother-hl1210w: fix ppd symlink path
Date: Mon, 27 Nov 2023 15:49:33 +0000
Message-ID: <270437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270437
X-GitHub-Login: mtzanidakis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Move the symlink of the PPD file to the CUPS model directory.

Fixes #269142.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270437
base-commit: c948d8fc4e2b57d38fcfd6610d7ea0c4f2a26677
