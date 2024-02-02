From: "DasenB" <DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluez: 5.71 -> 5.72
Date: Fri, 02 Feb 2024 14:42:38 +0000
Message-ID: <285808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285808
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump bluez to latest release.  I added `python3.pkgs.pygments` to native build inputs as it seems to be neccessary now for bluez to build.

Changelog of the bluez update: https://github.com/bluez/bluez/compare/5.71...5.72

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285808
base-commit: 97b17f32362e475016f942bbdfda4a4a72a8a652
