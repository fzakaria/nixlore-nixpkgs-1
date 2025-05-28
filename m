From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OWNERS: add owners for authelia files
Date: Wed, 28 May 2025 20:02:11 +0000
Message-ID: <411864.patch.c599075cba42@nixpkgs.nixlore.dev>
In-Reply-To: <411864@nixpkgs.nixlore.dev>
References: <411864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411864/commits/c599075cba42cbdc26ff67bfb384b7efca1e073f
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 1ae7686efbb6..716dfd2df5b7 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -477,6 +477,9 @@ pkgs/development/interpreters/erlang/   @NixOS/beam
 pkgs/development/interpreters/elixir/   @NixOS/beam
 pkgs/development/interpreters/lfe/      @NixOS/beam
 
+# Authelia
+pkgs/servers/authelia/ @06kellyjac @dit7ya @nicomem
+
 # OctoDNS
 pkgs/by-name/oc/octodns/ @anthonyroussel
 
