From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Sat, 03 Aug 2024 02:01:00 +0000
Message-ID: <326094.c2266329139@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2266329139
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to consider this one-line alternative: #261801

FYI, as far as I can tell, that PR doesn't actually fix the problem, but just adds a nix-specific way to work around the problem. With that PR, nested `venv`s would still be broken, but you could achieve a similar result by manually adding stuff to `NIX_PYTHONPATH`.

So properly fixing venvs is still probably desirable.
