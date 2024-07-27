From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-mapnik: drop nose dependency
Date: Sat, 27 Jul 2024 20:19:53 +0000
Message-ID: <330432.c2254244942@nixpkgs.nixlore.dev>
In-Reply-To: <330432@nixpkgs.nixlore.dev>
References: <330432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330432#issuecomment-2254244942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I guess there’s some incompatibility with Mapnik or something going on here; not worth the effort to figure out now. It’s okay to just migrate over to `pyproject = true;` and skip the bump. Thank you for trying, though!
