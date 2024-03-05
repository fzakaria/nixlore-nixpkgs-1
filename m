From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Tue, 05 Mar 2024 08:28:37 +0000
Message-ID: <290662.c1978206690@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1978206690
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/libacr38u/default.nix#L8  is trying to perform a fetchURL from http://http.debian.net/debian/pool/main/a/acr38/acr38_1.7.11.orig.tar.bz2     That URL does not exist anymore, so libacr38u must be broken. I am very surprised no one else has reported this. It seems like I am the only one still using an ACR38U eid card reader on NixOS..... Maybe support for ACR38U has been deprecated on NixOS, because nobody is willing to maintain it on NixOS? The whole section http://http.debian.net/debian/pool/main/a/acr38  does not exist anymore....
