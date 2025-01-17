From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] deepin desktop environment: remove packages I no longer maintain
Date: Fri, 17 Jan 2025 01:55:35 +0000
Message-ID: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are broken or outdated in nixpkgs for various reasons. The upstream never actively adapts to the new version of dependencies (such as ffmpeg). The cmake usage of some projects is still very confusing. Some projects rely on freeimage with security vulnerabilities in the old version. Although the new version no longer depends on it, the [deepin-ocr-plugin-manager](https://github.com/linuxdeepin/deepin-ocr-plugin-manager) they rely on does not seem to be the some version in github and cannot be compiled. I have no interest or patience to maintain them.

They are not essential components of a desktop environment, and many alternatives are available, so I decided to remove them

If anyone wants to maintain them, welcome, I can help with testing and reviewing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374427
base-commit: 0993fc268872148cebcd1fac8660a8b8ced49542
