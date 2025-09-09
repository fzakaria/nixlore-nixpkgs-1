From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Tue, 09 Sep 2025 14:17:46 +0000
Message-ID: <422562.c3270955441@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3270955441
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @pSub: Looks like this breaks `stuntrally`. Could you take a look here?

Looks like stuntrally is seriously outdated, version `2.7` - from `11. 11. 2022` https://github.com/NixOS/nixpkgs/issues/416166
2.x changelog: https://github.com/stuntrally/stuntrally/blob/master/docs/changelog.md
recent changelog: https://github.com/stuntrally/stuntrally3/blob/main/docs/Changelog.md

I'm not sure the package is maintained anymore, last maintainer commit is from 1189 days ago.
