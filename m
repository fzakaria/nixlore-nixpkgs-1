From: "Ivan Kovalev" <ivan@ikovalev.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc: add cloudflare-ddns to release notes
Date: Sun, 30 Mar 2025 16:46:42 +0000
Message-ID: <394668.patch.5d4072628991@nixpkgs.nixlore.dev>
In-Reply-To: <394668@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668/commits/5d40726289914295fe7123943ea07395c68aa2b2
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 3871e9ad9a57..c68d748e078d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -95,3 +95,5 @@
 - `neovim`: Added support for the `vim.o.exrc` option, the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.
 
   See the neovim help page [`:help startup`](https://neovim.io/doc/user/starting.html#startup) for more information, as well as [the nixpkgs neovim wrapper documentation](#neovim-custom-configuration).
+
+- `cloudflare-ddns`: Added package cloudflare-ddns.
