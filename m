From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Fri, 22 Mar 2024 13:59:53 +0000
Message-ID: <292148.c2015170985@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-2015170985
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg PTAL:

* added doc comments for qt and gtk versions
* added `--gtk-version=` flag

Still not sure whether we should go with the whole "wrapQtApp" thing. But I think this is already an improvements, and I personally would rather stop here, as I don't want to do a larger refactor here.
