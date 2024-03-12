From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: add ollama service to release notes
Date: Tue, 12 Mar 2024 01:29:57 +0000
Message-ID: <295192.patch.5f6d9b9fba48@nixpkgs.nixlore.dev>
In-Reply-To: <295192@nixpkgs.nixlore.dev>
References: <295192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295192/commits/5f6d9b9fba48c6d507abed4798c70804075064a0
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 24d7531d3c9d..cc3659b955df 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1096,6 +1096,8 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   applications run faster by prefetching binaries and shared objects.
   Available as [services.preload](#opt-services.preload.enable).
 
+- [ollama](https://ollama.com), server for running large language models locally.
+
 ### Other Notable Changes {#sec-release-23.11-nixos-notable-changes}
 
 - The new option `system.switch.enable` was added. It is enabled by default.
