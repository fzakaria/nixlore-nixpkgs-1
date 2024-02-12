From: "brocking" <4500779+brrrocking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: deps pin pydantic_1
Date: Mon, 12 Feb 2024 13:47:06 +0000
Message-ID: <288293.patch.019cdcaebe26@nixpkgs.nixlore.dev>
In-Reply-To: <288293@nixpkgs.nixlore.dev>
References: <288293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288293/commits/019cdcaebe26806902068a54f99640569854b06b
X-GitHub-Login: brrrocking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tribler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index fc8377a4d113..e5949d2b11aa 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     pony
     psutil
     pyasn1
-    pydantic
+    pydantic_1
     pyopenssl
     pyyaml
     sentry-sdk
