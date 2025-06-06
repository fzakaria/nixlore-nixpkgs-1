From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 15:33:56 +0000
Message-ID: <414472.c2949632871@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2949632871
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently SDL2-era we just had programs do wrapping for zenity: https://github.com/NixOS/nixpkgs/blob/f811655d3cedfb4d48d59b092fd6fe7eccd50658/pkgs/by-name/me/mepo/package.nix#L76

Not sure this is the ideal solution...
