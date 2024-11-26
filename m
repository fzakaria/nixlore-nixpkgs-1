From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Tue, 26 Nov 2024 10:13:36 +0000
Message-ID: <358759.c2500205891@nixpkgs.nixlore.dev>
In-Reply-To: <358759@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#issuecomment-2500205891
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `-Wno-enum-constexpr-conversion` still works on LLVM 19, then I guess so.
