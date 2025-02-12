From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/66] nixos/nextjs-ollama-llm-ui: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:29 +0000
Message-ID: <381524.patch.48e6716642ad@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/48e6716642adf3794771ed0849414b17f693c1c8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
index cbb0ce813a34..b656362cf192 100644
--- a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
+++ b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
@@ -18,7 +18,7 @@ in
         on your personal computer.
         This service is stateless and doesn't store any data on the server; all data is kept
         locally in your web browser.
-        See https://github.com/jakobhoeg/nextjs-ollama-llm-ui.
+        See <https://github.com/jakobhoeg/nextjs-ollama-llm-ui>.
 
         Required: You need the Ollama backend service running by having
         "services.nextjs-ollama-llm-ui.ollamaUrl" point to the correct url.
