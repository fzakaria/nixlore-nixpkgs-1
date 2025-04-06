From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/rl-2505: mention Emacs 29 Macport patches and Emacs 28 Macport removal
Date: Sun, 06 Apr 2025 19:23:17 +0000
Message-ID: <396631.patch.04b62175ae12@nixpkgs.nixlore.dev>
In-Reply-To: <396631@nixpkgs.nixlore.dev>
References: <396631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396631/commits/04b62175ae123ab6be2cc2602c072e0b7e35f04a
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 13e77a36970b..d3e81edc6180 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -468,6 +468,7 @@
 - `docker_24` has been removed, as it was EOL with vulnerabilities since June 08, 2024.
 
 - Emacs 28 and 29 have been removed.
+- Emacs 28 Macport has been removed, while patches for CVE-2024-53920 and CVE-2025-1244 have been backported to Emacs 29 Macport.
 
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
   2.0](https://github.com/containerd/containerd/blob/main/docs/containerd-2.0.md) documentation for more
