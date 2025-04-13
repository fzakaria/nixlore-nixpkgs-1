From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xkeyboard-config, xtrans, xorg-{cf-files,docs,sgml-doctools}: refactor and move to pkgs/by-name from xorg namespace
Date: Sun, 13 Apr 2025 15:44:28 +0000
Message-ID: <398391.c2800003446@nixpkgs.nixlore.dev>
In-Reply-To: <398391@nixpkgs.nixlore.dev>
References: <398391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398391#issuecomment-2800003446
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe take out `lndir` as well? It seems to be the least X-related program under `xorg` namespace
