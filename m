From: "Gwenn Le Bihan" <hey@ewen.works>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] to squash
Date: Fri, 23 May 2025 20:04:59 +0000
Message-ID: <410292.patch.b6925769ddaf@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/b6925769ddafde327d3571c746b941b10d8930d7
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 8d4375061e1b..fdea42cf556f 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -111,7 +111,9 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
    Some notes:
 
-   - Add yourself as the maintainer of the package, in a separate commit.
+   - Add yourself as the maintainer of the package.
+   
+      - If this is your first time contributing (welcome!), add yourself to `maintainers/maintainer-list.nix` in a separate commit
 
    - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
