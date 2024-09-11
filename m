From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossip: add missing dependencies
Date: Wed, 11 Sep 2024 15:18:03 +0000
Message-ID: <341182.c2343969761@nixpkgs.nixlore.dev>
In-Reply-To: <341182@nixpkgs.nixlore.dev>
References: <341182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341182#issuecomment-2343969761
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postFixup` should be conditioned on `!stdenv.isDarwin`. `patchelf` doesn’t work with Mach-O, and that particular fixup probably isn’t needed on Darwin anyway.
