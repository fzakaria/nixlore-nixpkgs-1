From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv_sdl2: add libx11
Date: Sun, 27 Apr 2025 08:27:46 +0000
Message-ID: <402189.c2833322145@nixpkgs.nixlore.dev>
In-Reply-To: <402189@nixpkgs.nixlore.dev>
References: <402189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402189#issuecomment-2833322145
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libX11` is not actually needed, it's already fixed on `main`: https://github.com/freeciv/freeciv/commit/00a9d69fa38d8618893e1eaad2830abb395ef25b
