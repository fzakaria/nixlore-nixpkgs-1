From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:09:54 +0000
Message-ID: <405305.c2863871982@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2863871982
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rpath things currently cause build failures on darwin

That was the motivation, see the description.

> Do you have a darwin machine to test this?

I'm running `nixpkgs-review-gha` but it may timeout if it causes too many rebuilds
