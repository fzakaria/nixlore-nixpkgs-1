From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.1.0 -> 1.1.2
Date: Mon, 25 Mar 2024 11:57:16 +0000
Message-ID: <297649.c2017839765@nixpkgs.nixlore.dev>
In-Reply-To: <297649@nixpkgs.nixlore.dev>
References: <297649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297649#issuecomment-2017839765
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup build for me also on darwin/arm64
```
shyim in ~
❯ nix build github:gaelreyrol/nixpkgs/a943160442362e63602d2053a901aedc15eb6b49#frankenphp

shyim in ~ took 1m7s
❯ ./result/bin/frankenphp -v
FrankenPHP 1.1.2 PHP 8.2.17 Caddy v2.7.6 h1:w0NymbG2m9PcvKWsrXO6EEkY9Ru4FJK8uQbYcev1p3A=
```
