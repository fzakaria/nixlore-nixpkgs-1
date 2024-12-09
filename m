From: "FabianRig" <88741530+FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add technitium-dns-server as argument
Date: Mon, 09 Dec 2024 10:47:50 +0000
Message-ID: <363529.patch.388293b84e55@nixpkgs.nixlore.dev>
In-Reply-To: <363529@nixpkgs.nixlore.dev>
References: <363529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363529/commits/388293b84e5595afaaa41fb36e2efbf15c5bf697
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/technitium-dns-server-library/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
index 365f8954075a..b4c2449b59cb 100644
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server-library/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   nix-update-script,
+  technitium-dns-server,
 }:
 buildDotnetModule rec {
   pname = "technitium-dns-server-library";
