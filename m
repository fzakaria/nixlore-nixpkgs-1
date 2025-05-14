From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Wed, 14 May 2025 15:45:29 +0000
Message-ID: <405245.c2880725130@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2880725130
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was also looking into getting rid of SDL2_classic versions of libraries (not SDL2_classic itself, which may still be useful if we notice other regressions later) and packages that need them can just override SDL2 inside these libs themselves

This may result in any `.override` inputs again being overridden. But how about moving the classic libs to `SDL2_classic.passthru`?
