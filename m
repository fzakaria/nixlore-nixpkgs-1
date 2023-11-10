From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.1 -> 5.1.5
Date: Fri, 10 Nov 2023 18:28:18 +0000
Message-ID: <265589.c1806216945@nixpkgs.nixlore.dev>
In-Reply-To: <265589@nixpkgs.nixlore.dev>
References: <265589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265589#issuecomment-1806216945
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The author of fcitx5 blames QT for the issue [QTBUG-118650](https://bugreports.qt.io/browse/QTBUG-118650).

After reverting [the commit](https://code.qt.io/cgit/qt/qtwayland.git/patch/?id=8ed9c8279fd568ce4222e196847b90ac4e362ee8) mentioned in that QTBUG, telegram does not freeze anymore for me. Should we revert it for `qt6.qtwayland`, or wait for a more fix elegant fix? That commit itself is a fix to another issue, according to its commit message.
