From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix missing GN dependency
Date: Tue, 04 Mar 2025 18:52:34 +0000
Message-ID: <386846.c2698592052@nixpkgs.nixlore.dev>
In-Reply-To: <386846@nixpkgs.nixlore.dev>
References: <386846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386846#issuecomment-2698592052
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is [present upstream](https://github.com/qt/qtwebengine-chromium/blob/130-based/chromium/qtwebengine/browser/pdf/BUILD.gn), but it seems the way these files are created loses commit history and every `X-based` branch has independent Git history (at least for this file). In other words, I can't find a commit to apply.
