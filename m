From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/README.md: reword "maintain your own package" part
Date: Sun, 22 Jun 2025 09:14:16 +0000
Message-ID: <418943.patch.4e582f846611@nixpkgs.nixlore.dev>
In-Reply-To: <418943@nixpkgs.nixlore.dev>
References: <418943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418943/commits/4e582f846611ae7f58f660f3ee5dfa5b913db448
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 8b9c7d961fa9..8a1e0b5ab3ae 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -59,7 +59,7 @@ Special care has to be taken with security-critical software components. Because
 
 This section describes a general framework of understanding and exceptions might apply.
 
-Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.
+If the package you'd like to submit doesn't meet the criteria above, you can still maintain and distribute it to Nix users in other ways, such as by including a `flake.nix` (or `default.nix` if you prefer not to use flakes) in the project's repository, or by submitting your package to the [Nix User Repository](https://github.com/nix-community/nur).
 
 ---
 
