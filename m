From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim: fix cross / strictDeps build
Date: Sat, 29 Mar 2025 13:37:37 +0000
Message-ID: <370553.c2763368230@nixpkgs.nixlore.dev>
In-Reply-To: <370553@nixpkgs.nixlore.dev>
References: <370553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370553#issuecomment-2763368230
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we switched SDL to SDL_compat -> sdl2-compat -> sdl3 -> ... -> Qt, x11Support now defaults to false for cross.

libpng fixed.
