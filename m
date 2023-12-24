From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backblaze-b2: add missing dependency setuptools
Date: Sun, 24 Dec 2023 09:38:55 +0000
Message-ID: <275980.c1868475039@nixpkgs.nixlore.dev>
In-Reply-To: <275980@nixpkgs.nixlore.dev>
References: <275980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275980#issuecomment-1868475039
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @linyinfeng I use https://github.com/kholia/OSX-KVM
>
> I might not get a chance to have a look at it today, but from logs, It looks like it should also be failing on master

The check already failed in <https://github.com/NixOS/nixpkgs/pull/274186/checks?check_run_id=19644084194>. It should be irrelevant to this pr. I think this pr can be merged first? I have opened an issue <https://github.com/NixOS/nixpkgs/issues/276427> to track the build failure on `x86_64-darwin`.
