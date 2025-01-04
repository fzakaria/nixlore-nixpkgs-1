From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent-enhanced: vulnerable version 4.6.7.10 on stable channel 24.11
Date: Sat, 04 Jan 2025 12:10:29 +0000
Message-ID: <370841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370841
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While on the unstable channel qbittorrent-enhanced has been updated past version 5.0.0 which solves https://nvd.nist.gov/vuln/detail/CVE-2024-51774
on the 24.11 channel, the available version is still 4.6.7.10 ; meanwhile qbittorrent is on version 5.0.1

It would be nice to get a backport of the update to the stable channel as well.
Maybe it could be backported all the way to version 5.0.3 since it's only a patch update from 5.0.1 and not a minor or major update.
https://github.com/qbittorrent/qBittorrent/compare/release-5.0.1...release-5.0.3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370841
