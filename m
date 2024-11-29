From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] nixos-rebuild-ng: remove unnecessary "from __future__ import annotations"
Date: Fri, 29 Nov 2024 20:13:55 +0000
Message-ID: <360215.patch.3a0c0975a8b6@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/3a0c0975a8b623129c7d1132934e4f3e35f1ce67
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py  | 2 --
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py | 2 --
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py         | 2 --
 3 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index 235ce9424e3a..ffd8c5bde454 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import platform
 import re
 import subprocess
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 2770a5a7d969..945a1154ee1b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 import logging
 import os
 import subprocess
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
index 0474c6671edd..77ddad740865 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
@@ -1,5 +1,3 @@
-from __future__ import annotations
-
 from types import ModuleType
 from typing import Any, Callable
 
