From: "i11010520" <i11010520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Wed, 12 Mar 2025 08:46:02 +0000
Message-ID: <388238.c2717079824@nixpkgs.nixlore.dev>
In-Reply-To: <388238@nixpkgs.nixlore.dev>
References: <388238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388238#issuecomment-2717079824
X-GitHub-Login: i11010520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ignoring doc/test targets temporarily to overcome kitty build error:
> 
> I found that even with that stanza in place, _darwin-rebuild build --flake_ still fails for me in the same way.

That temporary trick(`makeFlags = [ "app" ];`)  did not work for me anymore  now:
```
'github:NixOS/nixpkgs/b62d2a95c72fb068aecd374a7262b37ed92df82b?narHash=sha256-cNRqdQD4sZpN7JLqxVOze4%2BWsWTmv2DGH0wNCOVwrWc%3D'
 (2025-03-11)
```
