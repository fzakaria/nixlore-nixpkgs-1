From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.bidict: overwrite bundled pytest.ini
Date: Fri, 29 Mar 2024 17:47:25 +0000
Message-ID: <300044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300044
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overwrite the bundled pytest.ini instead of calling pytest with `-c /dev/null` to bypass it.

For some reason the latter suddenly started failing with a PermissionError on Darwin after working fine for the last 11 days.

Fixes #299933

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300044
base-commit: 9ce47d84cddede3ee9330f63f458e60e267f939c
