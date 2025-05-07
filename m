From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: minor improvements
Date: Wed, 07 May 2025 18:37:38 +0000
Message-ID: <404501.c2859836787@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501#issuecomment-2859836787
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> UH. Doing a cross crashes, complains about missing Xlib headers - something is wrong here!

Oh, my bad, X11 is actually needed even without tests despite CMakeLists listing it as optional. Removed that commit.
