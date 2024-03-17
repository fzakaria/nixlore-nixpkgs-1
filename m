From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc-locales
Date: Sun, 17 Mar 2024 07:51:02 +0000
Message-ID: <295433.c2002349923@nixpkgs.nixlore.dev>
In-Reply-To: <295433@nixpkgs.nixlore.dev>
References: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-2002349923
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could someone help me with what `/build/build/../glibc-2.38/configure` refers to?

I'd assume that it refers to [this](https://github.com/NixOS/nixpkgs/blob/8a47d06c77285f3b5a4c58991a5287441c2cee83/pkgs/development/libraries/glibc/common.nix#L238), but it doesn't really make much sense to me why it uses /build from the filesystem root, not some actual build location. `../build` was created before, but not `/build/build` as far as I can tell.
