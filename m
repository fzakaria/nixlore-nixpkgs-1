From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Wed, 12 Apr 2023 13:01:19 +0000
Message-ID: <295044.c1988795011@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988795011
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of package-local variables came up again [here](https://github.com/NixOS/nixpkgs/pull/194475/files#r1164096035) when supporting overlay-style `mkDerivation` in a language integration.

Whatever we use to construct packages should have a namespace where generic code can put or look for information that doesn't automatically end up in the build sandbox and affecting hashes.
