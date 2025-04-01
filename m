From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Brother MFC-J4335DW driver
Date: Tue, 01 Apr 2025 06:54:51 +0000
Message-ID: <395055.c2768362672@nixpkgs.nixlore.dev>
In-Reply-To: <395055@nixpkgs.nixlore.dev>
References: <395055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395055#issuecomment-2768362672
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't own the printer (and it's been 8 years since I packaged the driver...) but if you look at my original pull request you'll find the "sources" never had the source code and required fairly involved binary hacking to use: https://github.com/NixOS/nixpkgs/pull/19499

Anyhow, you might be able to look at what Arch extracts from the rpm and the comment I left in the pull request to figure out how to hack the hardcoded paths in the binaries and get basic printing going at least without having to go as far as I needed: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=brother-mfc-j4335dw

Alternatively, it seems brother released some of the sources for similar printers so maybe the sources are close enough to use to reverse things: https://github.com/illwieckz/debian_copyist_brother/tree/master/material/sources/cupswrapper-ql710w-src-1.1.1-1/brcupsconfig

Regard,
