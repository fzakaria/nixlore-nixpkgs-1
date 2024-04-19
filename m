From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove licenses.gpl2
Date: Fri, 19 Apr 2024 01:36:23 +0000
Message-ID: <305036.c2065590390@nixpkgs.nixlore.dev>
In-Reply-To: <305036@nixpkgs.nixlore.dev>
References: <305036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305036#issuecomment-2065590390
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a big :-1: on removing `licenses.gpl2`. It has distincly different SPDX id: `GPL-2.0` vs `GPL-2.0-only`.
This field is useful to map data from external packaging tools like `pyproject.toml` to Nix.
