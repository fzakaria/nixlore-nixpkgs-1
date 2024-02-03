From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver.xkb: deprecation warnings missing
Date: Sat, 03 Feb 2024 08:02:39 +0000
Message-ID: <272510.c1925205613@nixpkgs.nixlore.dev>
In-Reply-To: <272510@nixpkgs.nixlore.dev>
References: <272510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272510#issuecomment-1925205613
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some bisecting it seems like the warning was activated after bumping the latest supported release to 23.11 in e08ce8d1d12a30de76768e8b03c2faf74351ad7f
