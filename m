From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] .github/CODEOWNERS: add buildbot
Date: Fri, 29 Dec 2023 06:24:53 +0000
Message-ID: <277466.patch.772e13831848@nixpkgs.nixlore.dev>
In-Reply-To: <277466@nixpkgs.nixlore.dev>
References: <277466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277466/commits/772e13831848cb1300f7855b9d5fe2cfa0acd93b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 8c25c757fca3..ed54c4ee3bfe 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -336,3 +336,8 @@ nixos/tests/zfs.nix                       @raitobezarius
 
 # Linux Kernel
 pkgs/os-specific/linux/kernel/manual-config.nix   @amjoseph-nixpkgs
+
+# Buildbot
+nixos/modules/services/continuous-integration/buildbot @Mic92 @zowoq
+nixos/tests/buildbot.nix                               @Mic92 @zowoq
+pkgs/development/tools/continuous-integration/buildbot @Mic92 @zowoq
