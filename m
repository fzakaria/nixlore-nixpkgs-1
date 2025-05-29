From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 15:29:49 +0000
Message-ID: <410912.c2919762283@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2919762283
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> quota breaks - options got removed
>
> ssl options break - options got removed

I'd look in a bit more detail once the PR is more finalised, but it should be possible to provide a sane migration path for removed/deprecated options using things like `mkDerivedConfig`, `mkChangedOptionModule`, `mkRenamedOptionModule`, etc.
