From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Tue, 24 Sep 2024 10:16:46 +0000
Message-ID: <344086.c2370859987@nixpkgs.nixlore.dev>
In-Reply-To: <344086@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#issuecomment-2370859987
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nodejs_18 might still need other patches or disabling of tests

https://github.com/NixOS/nixpkgs/blob/6030d7893fe38c8e7655c707ee1d9748958c177b/pkgs/development/web/nodejs/nodejs.nix#L261-L267

~v18.x is fine actually, no test runs -> no test failures :D~ EDIT: I read it wrong, it's only disabled on macOS.
