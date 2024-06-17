From: "xorwyrm" <xorwyrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiconv-darwin (static)
Date: Mon, 17 Jun 2024 16:44:19 +0000
Message-ID: <320448.c2173875164@nixpkgs.nixlore.dev>
In-Reply-To: <320448@nixpkgs.nixlore.dev>
References: <320448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320448#issuecomment-2173875164
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That PR enables static builds with a flag and such but it doesn't mention `lipo` anywhere. I think this is just a missing nativeBuildInput.

That was my guess too. I seem to get that same error whether I'm using a version of nixpkgs with the PR merged or not. I tried just overriding the package on my end to add bintools but it led to infinite recursion errors.
