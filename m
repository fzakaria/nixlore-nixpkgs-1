From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/tools: add missing options in synopsis of nixos-generate-config manpage
Date: Tue, 16 Jul 2024 20:50:22 +0000
Message-ID: <327740.patch.a56c2e2b44d1@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/a56c2e2b44d152d2edc881c06f6be6eb60b48933
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/manpages/nixos-generate-config.8     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/manpages/nixos-generate-config.8 b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
index 6e35959ff119..75ac92cc160a 100644
--- a/nixos/modules/installer/tools/manpages/nixos-generate-config.8
+++ b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
@@ -9,9 +9,14 @@
 .
 .Sh SYNOPSIS
 .Nm nixos-generate-config
-.Op Fl -force
-.Op Fl -root Ar root
+.Op Fl -help
 .Op Fl -dir Ar dir
+.Op Fl -root Ar root
+.Op Fl -force
+.Op Fl -no-filesystems
+.Op Fl -show-hardware-config
+.Op Fl -show-templates
+.Op Fl -template Ar template
 .
 .
 .
