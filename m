From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_ttf: fix version string
Date: Sun, 18 May 2025 21:44:31 +0000
Message-ID: <408511.c2889227199@nixpkgs.nixlore.dev>
In-Reply-To: <408511@nixpkgs.nixlore.dev>
References: <408511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408511#issuecomment-2889227199
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.1` is introduced in https://github.com/libsdl-org/SDL_ttf/commit/0aa2732af12da0448bf2d4c1d5aad4eed3fe2aa8. `SDL_TTF_VERSION` still reads 2.0.11
