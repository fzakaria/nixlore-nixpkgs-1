From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gajim 1.9.5 misses the entire `/share` subdir
Date: Wed, 23 Oct 2024 07:42:45 +0000
Message-ID: <350652.c2431170583@nixpkgs.nixlore.dev>
In-Reply-To: <350652@nixpkgs.nixlore.dev>
References: <350652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350652#issuecomment-2431170583
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the culprit: @jfvillablanca deleted old metadata lines without replacing them with `make.py`, like Arch maintainers [did](https://gitlab.archlinux.org/archlinux/packaging/packages/gajim/-/commit/ff670fcc620442b1ddd0955a1e62bd5a7f21e97b#9b9baac1eb9b72790eef5540a1685306fc43fd6c_47_38).

I will make a PR in a mo
