From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] docs: mention that adding yourself to the maintainers must be done in a separate commit
Date: Fri, 23 May 2025 20:04:58 +0000
Message-ID: <410292.patch.3bd95c8dd224@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/3bd95c8dd224990ba422a80ec31a224d66b8c1e0
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/410164#discussion_r2105271033
---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 878db5df8397..8d4375061e1b 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -111,7 +111,7 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
    Some notes:
 
-   - Add yourself as the maintainer of the package.
+   - Add yourself as the maintainer of the package, in a separate commit.
 
    - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
