From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using a custom libc derivation
Date: Tue, 15 Apr 2025 03:32:21 +0000
Message-ID: <307600.c2803681657@nixpkgs.nixlore.dev>
In-Reply-To: <307600@nixpkgs.nixlore.dev>
References: <307600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307600#issuecomment-2803681657
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there *is* [a way to override the libc](https://github.com/MidstallSoftware/nulibc/blob/master/flake.nix#L72). It involves creating an overlay that has a libcCrossChooser. I'm yet to test it with the latest upstream bionic libc though.  If this is the correct way to do this it'd be great if it can be documented.
