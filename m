From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch properly
Date: Sat, 21 Sep 2024 03:37:01 +0000
Message-ID: <343406.c2364980177@nixpkgs.nixlore.dev>
In-Reply-To: <343406@nixpkgs.nixlore.dev>
References: <343406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343406#issuecomment-2364980177
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue before, try unsetting `SDL_VIDEO_DRIVER` (was `wayland` for me).
