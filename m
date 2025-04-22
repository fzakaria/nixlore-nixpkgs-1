From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: remove nondeterminism from build
Date: Tue, 22 Apr 2025 11:04:40 +0000
Message-ID: <400807.c2820968909@nixpkgs.nixlore.dev>
In-Reply-To: <400807@nixpkgs.nixlore.dev>
References: <400807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400807#issuecomment-2820968909
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Conceptually SGTM, has this been submitted upstream?

Yes, attached to https://bugreports.qt.io/browse/QTBUG-136068 as the branching strategy of https://github.com/qt/qtwebengine-chromium is not clear to me (that repo is pulled into https://github.com/qt/qtwebengine as a submodule)
