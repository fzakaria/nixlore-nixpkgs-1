From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] udev: substitute /usr/bin/cat in rules
Date: Fri, 03 Jan 2025 23:00:43 +0000
Message-ID: <370740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370740
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alsa-utils 1.2.13 introduced a change to a udev rules file that references /usr/bin/cat, so let's substitute that too.

avoids NixOS build failure with "/usr/bin/cat is called in udev rules but is not executable or does not exist".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370740
base-commit: 7f5756b006eb2761bc02c1e0482fd074f21e6917
