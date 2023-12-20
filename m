From: "Cybolic" <Cybolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Wed, 20 Dec 2023 00:09:28 +0000
Message-ID: <275384.c1863642206@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863642206
X-GitHub-Login: Cybolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning just the `steam` package to revision ~195248b~ 452b816  lets it work again. This is the commit just before the three last commits (on 2023-12-14) to the steam package.
It would seem the first of those three commits (195248b) is what broke steam as none of the later ones work either.
