From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc: add release note for openafsServer.privilegedAdministrators
Date: Fri, 23 Aug 2024 14:32:06 +0000
Message-ID: <336793.patch.282901c6702c@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793/commits/282901c6702c665c3c4d09a8bfc6c5310f83f6fc
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index d5ca4a555459..7fbed94ebe0f 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -513,6 +513,8 @@
 
 - `programs.fzf.keybindings` now supports the fish shell.
 
+- The OpenAFS server module now supports setting the list of privileged administrator users declaratively via the `services.openafsServer.privilegedAdministrators` option.
+
 - `gerbera` now has wavpack support.
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
