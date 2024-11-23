From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etesync-dav: update default apiurl
Date: Sat, 23 Nov 2024 10:16:59 +0000
Message-ID: <358373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358373
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the default api url of etesync-dav to correspond with the upstream default. This was changed upstream in September 2020: https://github.com/etesync/etesync-dav/commit/c9f89e761a914b3fe562917c732dadd275b54bbf and https://github.com/etesync/etesync-dav/commit/dd5440972d1ef6e61887abae9c0f96f2793919b2

Fixes #251635

Fixed during #ZurichZHF

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358373
base-commit: 0d992c680b79302764e98a26346d5309a1d03251
