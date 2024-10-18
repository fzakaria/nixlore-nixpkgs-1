From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: Make all systemd unit scripts work with enableStrictShellChecks enabled
Date: Fri, 18 Oct 2024 16:27:50 +0000
Message-ID: <349572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349572
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#311394 introduced a new option to make use of `pkgs.writeShellApplication` for systemd unit scripts. Many services in NixOS currently don't build with this option enabled. Let's track fixes in this issue.

## How to find issues

Enable `systemd.enableStrictShellChecks` and try to build your systems or NixOS tests. Most of these are going to be low-hanging fruits, so this is a great opportunity for new contributors!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349572
