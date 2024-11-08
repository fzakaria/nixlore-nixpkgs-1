From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks can be called multiple times (but inconsistently)
Date: Fri, 08 Nov 2024 03:09:57 +0000
Message-ID: <354220.c2463670869@nixpkgs.nixlore.dev>
In-Reply-To: <354220@nixpkgs.nixlore.dev>
References: <354220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354220#issuecomment-2463670869
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be sufficient to just embed spaces around the expansion i.e. `" ${!varSlice-} "` (but I haven't had a chance to test this yet, given that it causes the world to rebuild)

`stdenv.override { setupScript = ./pkgs/stdenv/generic/setup.sh; }`
