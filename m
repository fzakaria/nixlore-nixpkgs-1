From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "renpy: drop `RENPY_DEPS_INSTALL`"
Date: Mon, 05 May 2025 21:49:23 +0000
Message-ID: <404470.c2852416886@nixpkgs.nixlore.dev>
In-Reply-To: <404470@nixpkgs.nixlore.dev>
References: <404470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404470#issuecomment-2852416886
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if darwin needs libGL and libX11 because sdl2-compat stopped propagating it, then likely linux needs it too

EDIT: ah, didn't see the `!`
