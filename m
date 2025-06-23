From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Mon, 23 Jun 2025 11:59:25 +0000
Message-ID: <417815.c2996201529@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#issuecomment-2996201529
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
1. fix building issues on qt6Packages.fcitx5-chinese-addons.
2. ~~remove qt5Packages.fcitx5-configtool and qt5Packages.fcitx5-chinese-addons, which only supports on qt6 now.~~ They are kept, because some other packages depended on them, though they are failed to build.
