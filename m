From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix cross compilation
Date: Sat, 21 Jun 2025 15:43:01 +0000
Message-ID: <418646.c2993642200@nixpkgs.nixlore.dev>
In-Reply-To: <418646@nixpkgs.nixlore.dev>
References: <418646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418646#issuecomment-2993642200
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I look at it, these bmp files are already installed into `libexec/installed-tests/SDL3` so this line should be just removed.
