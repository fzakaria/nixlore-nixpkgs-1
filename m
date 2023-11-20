From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt6.6 popup issue in wayland (affects telegram-desktop) patch available
Date: Mon, 20 Nov 2023 12:59:41 +0000
Message-ID: <268710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268710
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Submenus (rendered as popups) in some qt apps (happens a lot in telegram-desktop) can make the app crash if one clicks outside while they are shown. It's a bug in qt6.6 that is foxed by this patch:

https://code.qt.io/cgit/qt/qtwayland.git/patch/?id=aae65c88

Other distros (Arch at least) include the patch already.
### Notify maintainers
@NickCao

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268710
