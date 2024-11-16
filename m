From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 16:13:07 +0000
Message-ID: <354823.c2480635095@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2480635095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand from arxiv repo, they use `setup.py`, there is no `pyproject.toml` present, should it be still set to true?

Yes, it should work nonetheless. (Although quite counter intuitive).

> I couldn't find explanation of the behaviour of `pythonOlder` either through google or `grep`ing through `nixpkgs`. Therefore wasn't sure if it is `<=` or `<`.

`pythonOlder` litterally means "if older", so `<`. "3.11" is not older than "3.11", itself.

> Just to learn it fully: is there a reason to avoid using `pname` variable there?

Yes, it could lead to a broken build if the name of the package is changed. It does not occur often, but this is considered as best practice.

Also, it is better to reply to the change requests directly in their individual message thread.
