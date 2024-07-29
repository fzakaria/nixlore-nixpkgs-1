From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Mon, 29 Jul 2024 00:13:16 +0000
Message-ID: <330736.c2254720905@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2254720905
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I always wondered why qtwebengine is build twice, thanks for solving the mystery! This is indeed some interesting design choice, why do we even have the `python3Package.qt6` package set? It's not like that qt is exposing some python api?
