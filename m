From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: wxwidgets_3_3
Date: Mon, 09 Jun 2025 15:37:53 +0000
Message-ID: <415346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415346
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxWidgets 3.3.0 is released: https://wxwidgets.org/news/2025/06/wxwidgets-3.3.0-released/

Instead of introducing `wxGTK33`, I'd suggest using the name `wxwidgets_3_3` and make `wxGTK33` an alias to it. The name change follows what has been done on [Arch Linux](https://archlinux.org/news/wxwidgets-32-update-may-need-manual-intervention/) and [Alpine Linux](https://repology.org/project/wxwidgets/versions). For us, the current `wxGTK32` is also a misnomer on Darwin, where Cocoa is used instead.

@FliegendeWurst @tfmoraes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415346
