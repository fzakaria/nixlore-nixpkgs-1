From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Tue, 19 Nov 2024 07:27:47 +0000
Message-ID: <354543.r2426914184@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#pullrequestreview-2426914184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > simply vendoring both files - upstream's release SHA-256.txt, and fonts.json, and with pure Nix, generate the derivations
> 
> If the font families information were still needed, we would have to download and unpack the tarballs and `fc-query` the info anyway.

Then I think at this point I would let it go - it is not that important and usually in people's configuration the font families of each font is something that should stay constant in future releases of nerd fonts.
