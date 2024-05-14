From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dropbox: 11.36.2 -> 12.0.0
Date: Tue, 14 May 2024 21:12:42 +0000
Message-ID: <311742.c2111150994@nixpkgs.nixlore.dev>
In-Reply-To: <311742@nixpkgs.nixlore.dev>
References: <311742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311742#issuecomment-2111150994
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311742` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- baserow
- baserow.dist
- maestral (python311Packages.maestral)
- maestral-gui
- maestral-gui.dist
- maestral.dist (python311Packages.maestral.dist)

  9 packages built:

- authentik
- git-annex-remote-dbx
- git-annex-remote-dbx.dist
- python311Packages.django-storages
- python311Packages.django-storages.dist
- python311Packages.dropbox
- python311Packages.dropbox.dist
- python311Packages.dropbox.doc
- tandoor-recipes
