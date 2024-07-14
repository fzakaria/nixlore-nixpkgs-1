From: "Darkflicker" <Darkflicker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyload-ng
Date: Sun, 14 Jul 2024 03:04:49 +0000
Message-ID: <326632.c2227178222@nixpkgs.nixlore.dev>
In-Reply-To: <326632@nixpkgs.nixlore.dev>
References: <326632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326632#issuecomment-2227178222
X-GitHub-Login: Darkflicker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for notifying me, the failure is caused by the `js2py` lib not yet working on python 3.12. Apparently the git upstream of pyload replaced it with `dukpy` which I'm packaging in #326984, so once that's done I'll get around to updating pyload (will probably have to switch to the git version since they rarely upload new releases to pypi).
> 
> For now you can override the python version as a workaround: `(pyload-ng.override { python3 = pkgs.python311; })`

The override works great. Thanks!
