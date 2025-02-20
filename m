From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeus-cli: init at 1.6.7
Date: Thu, 20 Feb 2025 16:50:58 +0000
Message-ID: <383699.patch.b7502c307fc9@nixpkgs.nixlore.dev>
In-Reply-To: <383699@nixpkgs.nixlore.dev>
References: <383699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383699/commits/b7502c307fc960c2bb6a3bf805481ec9c85e3dbb
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ze/zeus-cli/fix_script_name.patch |   12 +
 pkgs/by-name/ze/zeus-cli/fix_writable.patch   |   42 +
 pkgs/by-name/ze/zeus-cli/package-lock.json    | 7670 +++++++++++++++++
 pkgs/by-name/ze/zeus-cli/package.nix          |   47 +
 4 files changed, 7771 insertions(+)
 create mode 100644 pkgs/by-name/ze/zeus-cli/fix_script_name.patch
 create mode 100644 pkgs/by-name/ze/zeus-cli/fix_writable.patch
 create mode 100644 pkgs/by-name/ze/zeus-cli/package-lock.json
 create mode 100644 pkgs/by-name/ze/zeus-cli/package.nix

[nixlore: this patch is 293389 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ze/zeus-cli/fix_script_name.patch b/pkgs/by-name/ze/zeus-cli/fix_script_name.patch
diff --git a/pkgs/by-name/ze/zeus-cli/fix_writable.patch b/pkgs/by-name/ze/zeus-cli/fix_writable.patch
diff --git a/pkgs/by-name/ze/zeus-cli/package-lock.json b/pkgs/by-name/ze/zeus-cli/package-lock.json
diff --git a/pkgs/by-name/ze/zeus-cli/package.nix b/pkgs/by-name/ze/zeus-cli/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b7502c307fc960c2bb6a3bf805481ec9c85e3dbb.patch
