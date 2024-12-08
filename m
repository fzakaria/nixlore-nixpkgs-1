From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pyqt-builder: 1.16.4 -> 1.17.0
Date: Sun, 08 Dec 2024 17:00:16 +0000
Message-ID: <362429.c2526223956@nixpkgs.nixlore.dev>
In-Reply-To: <362429@nixpkgs.nixlore.dev>
References: <362429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362429#issuecomment-2526223956
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 12 packages failed to build:

Most of them fail on release-24.11, too, but `xyce-parallel` seems to be new (or meanwhile fixed on the target branch alread)
