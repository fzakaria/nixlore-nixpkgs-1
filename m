From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dropbox: refactor
Date: Wed, 08 May 2024 12:41:37 +0000
Message-ID: <310087.c2100491142@nixpkgs.nixlore.dev>
In-Reply-To: <310087@nixpkgs.nixlore.dev>
References: <310087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310087#issuecomment-2100491142
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310087` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- baserow
- baserow.dist

  13 packages built:

- authentik
- git-annex-remote-dbx
- git-annex-remote-dbx.dist
- maestral (python311Packages.maestral)
- maestral-gui
- maestral-gui.dist
- maestral.dist (python311Packages.maestral.dist)
- python311Packages.django-storages
- python311Packages.django-storages.dist
- python311Packages.dropbox
- python311Packages.dropbox.dist
- python311Packages.dropbox.doc
- tandoor-recipes

`baserow` is already broken on master.
