From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Tue, 10 Sep 2024 08:51:01 +0000
Message-ID: <335482.c2340056251@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2340056251
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aktaboot

> but that shouldn't block the update since the module was not compatible with < 6.1 anw

Not sure I understand this right but from my recollection on doing an update previously (https://github.com/NixOS/nixpkgs/pull/300781#issuecomment-2038002311) everything from 5.4 non-hardened still built?

I'm not against dropping the support for older kernel-versions (I don't use them) but I want to avoid issues when merging this :) Otherwise LGTM, will give it a try if I can but not a blocker.
