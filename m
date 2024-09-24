From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook does not wrap `$bin/bin/*`
Date: Tue, 24 Sep 2024 10:11:11 +0000
Message-ID: <344178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344178
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

When a Qt app is installed in `$bin/bin/something`, it is not wrapped, because `$prefix` here is `$out`:

https://github.com/NixOS/nixpkgs/blob/2232cae40679f8f1c1694f800d5ddaed6fc15409/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L79

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344178
