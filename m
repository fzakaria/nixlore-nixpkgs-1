From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:37:53 +0000
Message-ID: <278718.c1877505411@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877505411
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, still it pointed me into the right direction, my path changed after I cleared the lua font cache by removing `$HOME/.texlive` which apparently contained a broken font.
I think this issue can be closed, except if there is a mechanism that could ensure that this cache is not mismatched with the nix store (which I doubt).
