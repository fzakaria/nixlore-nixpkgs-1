From: "Luk45135" <Luk45135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.streamrip
Date: Sat, 20 Apr 2024 18:09:54 +0000
Message-ID: <305034.c2067745966@nixpkgs.nixlore.dev>
In-Reply-To: <305034@nixpkgs.nixlore.dev>
References: <305034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305034#issuecomment-2067745966
X-GitHub-Login: Luk45135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It build successfully when i remove windows-curses from pyproject.toml, but when i try to use it it gives me an AssertionError in db.py line 67 when it tries to assert some path. I don't know if its an error with removing windows-curses or if i missed some option i need to enable for it to work with Nix.
