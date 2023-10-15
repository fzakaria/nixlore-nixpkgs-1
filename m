From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: remove useless .npmrc
Date: Sun, 15 Oct 2023 16:13:50 +0000
Message-ID: <261245.patch.2a4e6feab183@nixpkgs.nixlore.dev>
In-Reply-To: <261245@nixpkgs.nixlore.dev>
References: <261245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261245/commits/2a4e6feab18360f30986243d09fc522904997d74
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/uptime-kuma/.npmrc | 1 -
 1 file changed, 1 deletion(-)
 delete mode 100644 pkgs/servers/monitoring/uptime-kuma/.npmrc

diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
deleted file mode 100644
index 521a9f7c0773..000000000000
--- a/pkgs/servers/monitoring/uptime-kuma/.npmrc
+++ /dev/null
@@ -1 +0,0 @@
-legacy-peer-deps=true
