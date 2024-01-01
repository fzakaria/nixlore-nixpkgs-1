From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] at-spi2-core: add flag to disable systemd support
Date: Mon, 01 Jan 2024 17:00:25 +0000
Message-ID: <278097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278097
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# at-spi2-core: add flag to disable systemd support

Instead of assuming that systemd is desired whenever it is availabe, introduce
flag that allows disabling systemd. This flag is still defaults to true as long
as systemd is available on the host platform.

This is no-rebuild change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278097
base-commit: 58376142c76f1782b233179fccc43d0b87b5e1fd
