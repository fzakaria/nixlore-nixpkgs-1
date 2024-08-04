From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nose: Fix nosetests distutils command
Date: Sun, 04 Aug 2024 12:12:15 +0000
Message-ID: <332225.c2267521186@nixpkgs.nixlore.dev>
In-Reply-To: <332225@nixpkgs.nixlore.dev>
References: <332225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332225#issuecomment-2267521186
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to port `mypaint` to pytest as per https://github.com/NixOS/nixpkgs/issues/331159 and noticed it still uses nose for doctests so I decided to tackle that first.

MyPaint uses slightly peculiar project structure (including SWIG-generated Python bindings for libmypaint) and for some reason, running `nosetests` directly is not able to find some `_mypaintlib`.
