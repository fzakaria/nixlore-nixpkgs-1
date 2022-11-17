From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Thu, 17 Nov 2022 15:33:33 +0000
Message-ID: <295044.c1988794973@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794973
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A modular `mkDerivation` would only provide the defaults it needs, but provide them nonetheless, making it a potentially simpler and more efficient solution for the problem to be solved in https://github.com/NixOS/nixpkgs/pull/201131 which can be summarized by the requirement:

Setting a "well-known" mkDerivation argument to its empty and default value should have no effect on the derivation hash.
