From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss: revert back to v3 as default
Date: Tue, 18 Feb 2025 03:12:24 +0000
Message-ID: <383000.patch.9e6de4ab6d1b@nixpkgs.nixlore.dev>
In-Reply-To: <383000@nixpkgs.nixlore.dev>
References: <383000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383000/commits/9e6de4ab6d1b85e1faf5bf9ebdd29a071ccc0b47
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v4 is too much of a breaking change at this point, including other packages in tree
---
 pkgs/by-name/ta/tailwindcss/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailwindcss/package.nix b/pkgs/by-name/ta/tailwindcss/package.nix
index e981f68a88e5..2c945ebfeadb 100644
--- a/pkgs/by-name/ta/tailwindcss/package.nix
+++ b/pkgs/by-name/ta/tailwindcss/package.nix
@@ -1 +1 @@
-{ tailwindcss_4 }: tailwindcss_4
+{ tailwindcss_3 }: tailwindcss_3
