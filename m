From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: replace SDL with SDL_compat
Date: Tue, 11 Mar 2025 22:54:13 +0000
Message-ID: <389106.c2715880163@nixpkgs.nixlore.dev>
In-Reply-To: <389106@nixpkgs.nixlore.dev>
References: <389106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389106#issuecomment-2715880163
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #386495 some time ago; it makes SDL_compat use SDL3 under the hood. If we are going to do mass migration then maybe we should merge it first to avoid doing it twice. It may be a bit more risky since sdl2-compat is newer, but I know that Arch Linux already uses this setup so it probably works reasonably well.
