From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip and fetchurl hash differs for the same file
Date: Mon, 23 Oct 2023 13:49:29 +0000
Message-ID: <262786.c1775244722@nixpkgs.nixlore.dev>
In-Reply-To: <262786@nixpkgs.nixlore.dev>
References: <262786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262786#issuecomment-1775244722
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why you need a new FOD here, as it will get unpacked anyway during that phase when using stdenv (https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1057). You can just use fetchurl.
