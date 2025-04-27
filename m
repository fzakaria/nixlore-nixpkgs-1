From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add owners for teleport files
Date: Sun, 27 Apr 2025 18:26:25 +0000
Message-ID: <402335.patch.eb5312b58319@nixpkgs.nixlore.dev>
In-Reply-To: <402335@nixpkgs.nixlore.dev>
References: <402335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402335/commits/eb5312b58319d7a5041cc2fa6f2c0146168d5e9e
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 7f43fd9ccfa3..8ab11c67379d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -469,3 +469,6 @@ pkgs/development/interpreters/lfe/      @NixOS/beam
 
 # OctoDNS
 pkgs/tools/networking/octodns/ @anthonyroussel
+
+# Teleport
+pkgs/servers/teleport   @arianvp @justinas @sigma @tomberek @freezeboy @techknowlogick @JuliusFreudenberger
