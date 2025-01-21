From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Tue, 21 Jan 2025 10:32:32 +0000
Message-ID: <374642.c2604333489@nixpkgs.nixlore.dev>
In-Reply-To: <374642@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#issuecomment-2604333489
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isPy27` is true for Python2 (PyPy2 will probably be supported longer than any CPython3 versions fully-language compatible with the currently existing ones) and false for Python3 (CPython3 and PyPy3).

In general, this derivation is supposed to be called via its python-packages reference, so `python3Packages.pygame_sdl2` (for the default version of python3).
