From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbmate: CLI application not included
Date: Mon, 04 Dec 2023 02:57:51 +0000
Message-ID: <271962.c1837761139@nixpkgs.nixlore.dev>
In-Reply-To: <271962@nixpkgs.nixlore.dev>
References: <271962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271962#issuecomment-1837761139
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to reproduce it. Works fine here:
```
$ nix shell nixpkgs#dbmate
$ dbmate --version
dbmate version 2.8.0
```
