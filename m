From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/transmission: can't execute any of the script-torrent-* scripts.
Date: Sun, 18 May 2025 08:16:07 +0000
Message-ID: <408283.c2888848924@nixpkgs.nixlore.dev>
In-Reply-To: <408283@nixpkgs.nixlore.dev>
References: <408283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408283#issuecomment-2888848924
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind. The issue was that I forgot to specify an actual path to the binary.

But the fact that there are missing `script-torrent-added`, `script-torrent-done-seeding` still make this issue relevant.

I will test these scripts, and if there are any issues, I will create another issue. Sorry for the ping!

Edit: all of them are working correctly.
