From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnice is broken on Darwin
Date: Sat, 17 May 2025 18:41:18 +0000
Message-ID: <408086.c2888532701@nixpkgs.nixlore.dev>
In-Reply-To: <408086@nixpkgs.nixlore.dev>
References: <408086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408086#issuecomment-2888532701
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gupnp 1.6 only has Linux in its platforms. This appears to be working as expected.

https://github.com/NixOS/nixpkgs/blob/daba7cfe73af2675db411691e6cd51a865b36aa1/pkgs/development/libraries/gupnp/1.6.nix#L76
