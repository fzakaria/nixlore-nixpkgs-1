From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] OWNERS: add owners for OctoDNS
Date: Tue, 29 Apr 2025 19:41:53 +0000
Message-ID: <402889.patch.b2cf5b453a0e@nixpkgs.nixlore.dev>
In-Reply-To: <402889@nixpkgs.nixlore.dev>
References: <402889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402889/commits/b2cf5b453a0ebb0adc3a9a44035f1526cf3f0c6c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 3ea1acac95ac..7f43fd9ccfa3 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -466,3 +466,6 @@ pkgs/development/beam-modules/          @NixOS/beam
 pkgs/development/interpreters/erlang/   @NixOS/beam
 pkgs/development/interpreters/elixir/   @NixOS/beam
 pkgs/development/interpreters/lfe/      @NixOS/beam
+
+# OctoDNS
+pkgs/tools/networking/octodns/ @anthonyroussel
