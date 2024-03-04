From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Mon, 04 Mar 2024 21:58:00 +0000
Message-ID: <290662.c1977534684@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977534684
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, if you go to https://ftp.debian.org/debian/pool/main/a/acr/
then click on https://ftp.debian.org/debian/pool/main/a/acr/acr_2.1.2-1~bpo12+1.dsc
then you will see Homepage: https://github.com/radareorg/acr

On https://github.com/radareorg/acr, you will see that it is about "ACR: Auto Conf Replacement"
The same acr package exists for NixOS and is already at version 2.1.2, but this has nothing to do with libacr38u
