From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eventlet
Date: Thu, 07 Dec 2023 01:20:32 +0000
Message-ID: <272430.c1843978224@nixpkgs.nixlore.dev>
In-Reply-To: <272430@nixpkgs.nixlore.dev>
References: <272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272430#issuecomment-1843978224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grep for ``python310 =`` and you will find that it includes bluez and X11 support. Generally er don't test packaged with full and it is frankly quite unused.

Are you constructing the overlay correct? If so you should rebuild everything with python310Full from probably setuptools or so. If not the overwrite might be incomplete and you could be using different interpreters.

Anyway I am inclined to close this as won't fix and my advise is to not use python3Full in such a case.
