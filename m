From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnat11
Date: Thu, 05 Sep 2024 09:43:06 +0000
Message-ID: <311555.c2331073168@nixpkgs.nixlore.dev>
In-Reply-To: <311555@nixpkgs.nixlore.dev>
References: <311555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311555#issuecomment-2331073168
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For https://nixos.wiki/wiki/Coreboot it is possible to just use `pkgs.gnat14` and it is working, this `gnat` dependency is also optional.
