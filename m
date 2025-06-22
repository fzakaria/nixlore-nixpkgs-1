From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/README.md: add notice for authors packaging their own projects
Date: Sun, 22 Jun 2025 09:14:15 +0000
Message-ID: <418943.patch.684334d39e65@nixpkgs.nixlore.dev>
In-Reply-To: <418943@nixpkgs.nixlore.dev>
References: <418943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418943/commits/684334d39e6508ba7acb40d3883674ea05f8f998
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index 0442822765b9..8b9c7d961fa9 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -31,6 +31,7 @@ Before adding a new package, please consider the following questions:
 * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
 * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
 * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.
+  * We warmly welcome upstream authors to package and maintain their own projects. However, please note that submitted projects should still have a noticeable number of users. Submitting newly created projects right after they are written is also generally discouraged. Nixpkgs is not an advertising platform for newly launched projects.
 * Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
 * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
   * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.
