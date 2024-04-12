From: "Someone Serge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] imgui: mention cmake integration in release notes
Date: Fri, 12 Apr 2024 19:09:19 +0000
Message-ID: <303682.patch.fdf0e19b73f0@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682/commits/fdf0e19b73f0f25818c72551a7eb5b2e3e73821e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 2338cf6e6fee..e50ec83fa05e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -25,6 +25,8 @@
 
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
-- Create the first release note entry in this section!
-
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+
+- To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
+  The derivation now installs "impl" headers selectively instead of by a wildcard.
+  Use `imgui.src` if you just want to access the unpacked sources.
