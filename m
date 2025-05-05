From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/dependabot.yml: disable default labels
Date: Mon, 05 May 2025 15:17:03 +0000
Message-ID: <404397.patch.2b5df8c18dcf@nixpkgs.nixlore.dev>
In-Reply-To: <404397@nixpkgs.nixlore.dev>
References: <404397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404397/commits/2b5df8c18dcf2d2fcbef9fea30db0739cf22251a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have our own labels and don't need "dependencies" or "github_actions"
labels.
---
 .github/dependabot.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/dependabot.yml b/.github/dependabot.yml
index 5ace4600a1f2..a909ff0fdde0 100644
--- a/.github/dependabot.yml
+++ b/.github/dependabot.yml
@@ -4,3 +4,4 @@ updates:
     directory: "/"
     schedule:
       interval: "weekly"
+    labels: [ ]
