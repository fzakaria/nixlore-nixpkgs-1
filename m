From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox in nativeBuildInputs breaks unpackPhase with local sources
Date: Sat, 09 Mar 2024 00:28:42 +0000
Message-ID: <294134.c1986598505@nixpkgs.nixlore.dev>
In-Reply-To: <294134@nixpkgs.nixlore.dev>
References: <294134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294134#issuecomment-1986598505
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toybox` conflicts with the `coreutils` provided by `stdenv`, so imo I'd expect some breakage - especially as `toybox` is not a proper replacement
