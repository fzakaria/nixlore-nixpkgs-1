From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox in nativeBuildInputs breaks unpackPhase with local sources
Date: Thu, 28 Mar 2024 21:12:32 +0000
Message-ID: <294134.c2026136927@nixpkgs.nixlore.dev>
In-Reply-To: <294134@nixpkgs.nixlore.dev>
References: <294134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294134#issuecomment-2026136927
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

technically, this could be fixed by running resholve on the stdenv builder so it uses absolute paths to coreutils, but i'm not sure if that makes sense to do.
