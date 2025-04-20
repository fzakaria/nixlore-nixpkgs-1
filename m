From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Sun, 20 Apr 2025 12:37:41 +0000
Message-ID: <400078.c2817151691@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2817151691
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should avoid changing upstream configuration when it's not required since this may cause issues if some dependent package relies on STB backend being used. IMO we should add a parameter like `enableSTB` that defaults to `true` controlling this and if someone wants to avoid using STB they can override it.
