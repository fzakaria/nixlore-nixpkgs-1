From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Wed, 12 Mar 2025 11:58:08 +0000
Message-ID: <386495.c2717648245@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2717648245
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now set my main system to use SDL_compat through sdl12-compat, and everything still builds and works perfectly. Including bottles, which sometimes can be fragile to dosbox changes. From a functionality perspective, i call this ready.
