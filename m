From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustdesk's headless mode.
Date: Sun, 30 Jun 2024 10:05:07 +0000
Message-ID: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since 1.2, rustdesk support headless mode. It try to install services to system. However, it failed. It should be included in nixpkgs.

### Steps to reproduce

![image](https://github.com/NixOS/nixpkgs/assets/74451279/8bdb52f2-044a-401b-ac14-828382c1e26c)

Allow linux headless

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

This is an feature request. So it was not required.

CC @0x4A6F for adding the new feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323554
