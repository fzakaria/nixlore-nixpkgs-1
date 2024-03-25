From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] linux-kernel: README.md: run unpackPhase properly when it's not a Bash function
Date: Mon, 25 Mar 2024 23:26:40 +0000
Message-ID: <299045.patch.75b4b14a3b2c@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/75b4b14a3b2c30a9d15826bc70a5644cd4801dde
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/README.md b/pkgs/os-specific/linux/kernel/README.md
index 84fb05fc07a2..714bc736264b 100644
--- a/pkgs/os-specific/linux/kernel/README.md
+++ b/pkgs/os-specific/linux/kernel/README.md
@@ -16,7 +16,7 @@
 
        ```console
        [nix-shell]$ pushd $(mktemp -d)
-       [nix-shell]$ unpackPhase
+       [nix-shell]$ eval "${unpackPhase:-unpackPhase}"
        ```
 
     3. For each supported platform (`i686`, `x86_64`, `uml`) do the following:
