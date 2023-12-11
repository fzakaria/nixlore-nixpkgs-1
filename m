From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pylint: 3.0.2 -> 3.0.3
Date: Mon, 11 Dec 2023 14:57:58 +0000
Message-ID: <273540.c1850247030@nixpkgs.nixlore.dev>
In-Reply-To: <273540@nixpkgs.nixlore.dev>
References: <273540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273540#issuecomment-1850247030
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got an evaluation error running nixpkgs-review due to a typo on python-updates
```
pkgs/development/python-modules/seabreeze/default.nix
15:# optional-dependenices
54:  passthru.optional-dependenices = {
```
