From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Wed, 14 May 2025 15:23:46 +0000
Message-ID: <407056.c2880656169@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2880656169
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this also on other games that use SDL2 (sdl2-compat) and OpenGL, for example I can reproduce the same behavior with `bzflag`.

I bisected the issue down to a9245b8f22bb81675d374aed93736930f5109503, but I wasn't able to determine what exactly in it caused the issue yet.
