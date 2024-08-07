From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `digikam` won't start with `QT_QPA_PLATFORM=wayland` anymore
Date: Wed, 07 Aug 2024 12:26:34 +0000
Message-ID: <332981.c2273352397@nixpkgs.nixlore.dev>
In-Reply-To: <332981@nixpkgs.nixlore.dev>
References: <332981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332981#issuecomment-2273352397
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this sounds really stupid, but this can be worked around by adding `qt6.qtwayland` to a package set.

It could be added to the `digikam` expression, but it might make more sense to add it to the qt wrapper.
