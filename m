From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Tue, 25 Feb 2025 00:35:08 +0000
Message-ID: <384150.rc1968624488@nixpkgs.nixlore.dev>
In-Reply-To: <384150.rc1966447514@nixpkgs.nixlore.dev>
References: <384150@nixpkgs.nixlore.dev> <384150.rc1966447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150#discussion_r1968624488
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -95,6 +98,7 @@ stdenv.mkDerivation rec {
>    makeFlags = optionals (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];

I wouldn't be able to augment `C_FLAGS` and `CXX_FLAGS` if I used the `{C,CXX}_FLAGS` shorthand. I could just clobber them entirely (they are empty at the start of configure anyway).
