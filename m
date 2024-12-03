From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmsman: only build helmsman subPackage
Date: Tue, 03 Dec 2024 08:00:45 +0000
Message-ID: <355293.c2513799684@nixpkgs.nixlore.dev>
In-Reply-To: <355293@nixpkgs.nixlore.dev>
References: <355293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355293#issuecomment-2513799684
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ArchLinux][1] and [Homebrew][2] both only build `cmd/helmsman`.

[1]: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=helmsman#n31
[2]: https://github.com/Homebrew/homebrew-core/blob/3ca27b4427119b93035e021d3bd255060b806b11/Formula/h/helmsman.rb#L24
