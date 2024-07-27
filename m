From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-mapnik: drop nose dependency
Date: Sat, 27 Jul 2024 16:08:32 +0000
Message-ID: <330432.c2254188565@nixpkgs.nixlore.dev>
In-Reply-To: <330432@nixpkgs.nixlore.dev>
References: <330432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330432#issuecomment-2254188565
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like it’s probably fine. I don’t know if the doctests are running or not but it’s not a big deal. Could you move to `pyproject = true;` and bump to the latest commit (since this is on an unstable Git version anyway)?
