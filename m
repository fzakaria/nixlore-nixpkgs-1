From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler: label changes to nixpkgs release notes as "has changelog"
Date: Thu, 26 Jun 2025 12:56:35 +0000
Message-ID: <420225.patch.5466bd2e9109@nixpkgs.nixlore.dev>
In-Reply-To: <420225@nixpkgs.nixlore.dev>
References: <420225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420225/commits/5466bd2e91092553492ac3c28c8b1ecef0a11605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously only the NixOS release notes were taken into account.
---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index c2fb60ff1b1f..95190ab16bf6 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -586,6 +586,7 @@
   - any:
       - changed-files:
           - any-glob-to-any-file:
+              - doc/release-notes/**/*
               - nixos/doc/manual/release-notes/**/*
 
 "8.has: maintainer-list (update)":
