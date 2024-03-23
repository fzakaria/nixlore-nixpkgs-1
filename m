From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: refactor rust programs to remove dependancy on pkg-config
Date: Sat, 23 Mar 2024 11:36:10 +0000
Message-ID: <297610.c2016462742@nixpkgs.nixlore.dev>
In-Reply-To: <297610@nixpkgs.nixlore.dev>
References: <297610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297610#issuecomment-2016462742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably makes a really negligible difference and compared to the effort of reimplementing the cross logic in nix, I highly doubt that that is worth it. Also keeping close to the build system upstream uses makes sure that we don't introduce subtle bugs and can easier report issues to upstream.

As you wrote earlier, reducing the duplicated builds done by tests would be much more worth wile and the decreased build time for every package would be wort wile. There is already an issue for that here #291222
