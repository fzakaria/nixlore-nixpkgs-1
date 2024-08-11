From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Sun, 11 Aug 2024 13:58:55 +0000
Message-ID: <261801.c2282770274@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2282770274
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, but that's the issue I'm fixing here. Basically I'm adding support
for nested environments.

El jue, 8 ago 2024, 16:51, Frederik Rietdijk ***@***.***>
escribió:

> To not break with nested environments. When you use prefixing or suffixing
> you can mix packages causing breakage.
>
> Check the sitecustomize.py. It also unsets the variables because they
> should not leak further.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2276024633>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAHNXDMGRLAWX2AXEPOJ3XTZQOAW3AVCNFSM6AAAAAA6FJFV32VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDENZWGAZDINRTGM>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
