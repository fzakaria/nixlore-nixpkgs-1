From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kime: 3.0.2 -> 3.1.1
Date: Wed, 14 Aug 2024 20:37:18 +0000
Message-ID: <334078.c2289831266@nixpkgs.nixlore.dev>
In-Reply-To: <334078@nixpkgs.nixlore.dev>
References: <334078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334078#issuecomment-2289831266
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider to use `mkDerivation finalAttrs`. 

`mkDerivation finalAttrs` makes it possible to use `overrideAttrs` properly unlike `rec`.
It's current recommendation model of nixpkgs and there is ongoing discussion to replace `rec` automatically.

Notes:
https://github.com/NixOS/nixpkgs/pull/119942
https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-2209394047

Related PR:
https://github.com/Riey/kime/pull/682
