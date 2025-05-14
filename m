From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Wed, 14 May 2025 15:49:36 +0000
Message-ID: <405245.c2880739544@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2880739544
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may result in any `.override` inputs again being overridden.

Hopefully we won't need them that much but fair point.

> But how about moving the classic libs to `SDL2_classic.passthru`?

Yeah, that makes sense.
