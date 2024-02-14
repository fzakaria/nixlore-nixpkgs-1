From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Wed, 14 Feb 2024 08:59:17 +0000
Message-ID: <288641.c1943330396@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-1943330396
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can't reproduce, `nix run github:NixOS/nixpkgs?ref=809cca784b9f72a5ad4b991e0e7bcf8890f9c3a6#gnucash -- test.gnucash` works as expected.

![image](https://github.com/NixOS/nixpkgs/assets/7698349/6474e6d1-9242-4228-9e0f-24946ccf6ee3)
(numbers are 0 due to my currency settings)

The bugs linked in the askubuntu page you linked ([Bug 798486](https://bugs.gnucash.org/show_bug.cgi?id=798486), [Bug 798537](https://bugs.gnucash.org/show_bug.cgi?id=798537)) suggest it's related with libEGL and possibly video drivers?
