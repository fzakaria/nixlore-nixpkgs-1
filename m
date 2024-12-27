From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ISSUE_TEMPLATE.md: clear the blank issue template
Date: Fri, 27 Dec 2024 22:07:35 +0000
Message-ID: <368656.patch.222f390e506a@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656/commits/222f390e506a7ae929ea8db67498297d08dd8d68
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the blank issue template to a simple HTML comment telling
users to use the forms instead, while still allowing experienced
contributors to create free-form issues.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .github/ISSUE_TEMPLATE.md | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE.md b/.github/ISSUE_TEMPLATE.md
index e6fc993c7656..80ca7d59cba3 100644
--- a/.github/ISSUE_TEMPLATE.md
+++ b/.github/ISSUE_TEMPLATE.md
@@ -1,11 +1,6 @@
-## Issue description
-
-
-
-### Steps to reproduce
-
-
-
-## Technical details
-
-<!-- Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line -->
+<!--
+    Please note: This blank issue template is meant for extraordinary issues
+    that do not fit the templates. Unless you know your issue is relevant to
+    Nixpkgs and requires the free-form blank issue, please use the issue
+    templates instead.
+-->
