From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PureRef
Date: Fri, 18 Oct 2024 12:04:17 +0000
Message-ID: <349517.c2422314559@nixpkgs.nixlore.dev>
In-Reply-To: <349517@nixpkgs.nixlore.dev>
References: <349517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349517#issuecomment-2422314559
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, adding a user agent fixes it. It looks like they do the same thing in the AUR package: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pureref
