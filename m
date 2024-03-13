From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/labeler.yml: add luarocks to `6.topic: lua`
Date: Wed, 13 Mar 2024 20:56:46 +0000
Message-ID: <295712.patch.5e36f618dee6@nixpkgs.nixlore.dev>
In-Reply-To: <295712@nixpkgs.nixlore.dev>
References: <295712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295712/commits/5e36f618dee69e290d3aecff7c22a9fdee2679ba
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index c3e834b0e7da..2f4d9744c68a 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -80,6 +80,7 @@
   - lib/**
 
 "6.topic: lua":
+  - pkgs/development/tools/misc/luarocks/*
   - pkgs/development/interpreters/lua-5/**/*
   - pkgs/development/interpreters/luajit/**/*
   - pkgs/development/lua-modules/**/*
