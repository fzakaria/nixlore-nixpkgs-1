From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] collabora-online: init at 24.04.6-1
Date: Sun, 28 Jul 2024 18:57:02 +0000
Message-ID: <330708.patch.3217f4aff079@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708/commits/3217f4aff0797d0a4283fac484bf67a711272f68
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-file-server-regex.patch               |   15 +
 .../co/collabora-online/package-lock.json     | 9897 +++++++++++++++++
 pkgs/by-name/co/collabora-online/package.nix  |  105 +
 pkgs/by-name/co/collabora-online/update.sh    |   38 +
 4 files changed, 10055 insertions(+)
 create mode 100644 pkgs/by-name/co/collabora-online/fix-file-server-regex.patch
 create mode 100644 pkgs/by-name/co/collabora-online/package-lock.json
 create mode 100644 pkgs/by-name/co/collabora-online/package.nix
 create mode 100755 pkgs/by-name/co/collabora-online/update.sh

[nixlore: this patch is 388753 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/collabora-online/fix-file-server-regex.patch b/pkgs/by-name/co/collabora-online/fix-file-server-regex.patch
diff --git a/pkgs/by-name/co/collabora-online/package-lock.json b/pkgs/by-name/co/collabora-online/package-lock.json
diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
diff --git a/pkgs/by-name/co/collabora-online/update.sh b/pkgs/by-name/co/collabora-online/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/3217f4aff0797d0a4283fac484bf67a711272f68.patch
