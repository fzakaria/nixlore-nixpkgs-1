From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Wed, 12 Jun 2024 07:20:20 +0000
Message-ID: <314248.c2162289516@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#issuecomment-2162289516
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of the dictionaries have build scripts, e.g. [mozcdic-ut-place-name](https://github.com/utuhiro78/mozcdic-ut-place-names/blob/main/src/make.sh?rgh-link-date=2024-05-24T15%3A00%3A08Z) (except for [mozcdic-ut-personal-names](https://github.com/utuhiro78/mozcdic-ut-personal-names)). Is there any merit in packaging the dictionaries "from source" rather than relying on the manually updated .txt.tar.bz2?

It's more a principle thing, I think — aside from some core bootstrapping libraries, Nixpkgs tries to compile things from source as much as possible to ensure that the compilation process is reproducible. Unwrapping and repackaging prebuilt files should only be done if there's no way to build the package correctly and/or reproducibly
