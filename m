From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc/rl-2505: mention removal of titaniumenv, titanium, and titanium-alloy
Date: Mon, 09 Dec 2024 22:49:45 +0000
Message-ID: <363755.patch.0e1abc9f4b8a@nixpkgs.nixlore.dev>
In-Reply-To: <363755@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755/commits/0e1abc9f4b8a60fcd1287cd7c7c88b29bdd7ddcd
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 9b39fb1869ea..473b3ecc365c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -221,6 +221,8 @@
 
 - `docker_24` has been removed, as it was EOL with vulnerabilites since June 08, 2024.
 
+- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance in Nixpkgs.
+
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
   2.0](https://github.com/containerd/containerd/blob/main/docs/containerd-2.0.md) documentation for more
   details.
