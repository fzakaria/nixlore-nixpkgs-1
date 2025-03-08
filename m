From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: symlink package config specification file into sdl.pc
Date: Sat, 08 Mar 2025 23:22:18 +0000
Message-ID: <388304.c2708532637@nixpkgs.nixlore.dev>
In-Reply-To: <388304@nixpkgs.nixlore.dev>
References: <388304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388304#issuecomment-2708532637
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running nixpkgs-review currently. This only caused ~25 rebuilds, none of which actually use `pkg-config` for SDL afaict.
However, applying a similar overlay to my system config, it now builds more than it previously did (globally replacing SDL -> SDL_compat is still broken, but not because of this.)
