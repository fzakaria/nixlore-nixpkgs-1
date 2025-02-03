From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyasynchat: fix tests
Date: Mon, 03 Feb 2025 11:44:27 +0000
Message-ID: <378792.c2630716007@nixpkgs.nixlore.dev>
In-Reply-To: <378792@nixpkgs.nixlore.dev>
References: <378792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378792#issuecomment-2630716007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`null` does work.  I did test that (just eval for the hash).  That's a generic thing somewhere deep, perhaps in `stdenv.mkDerivation`.
