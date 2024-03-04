From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Mon, 04 Mar 2024 21:35:49 +0000
Message-ID: <290662.c1977501000@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1977501000
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the acr38u library packages in nixpkgs still builds version `1.7.11`, while `2.1.2` is available in the Debian archives used by the package (http://ftp.debian.org/debian/pool/main/a/acr/) . I assume the old version was compiled against an old version of pcscd, and the newer versions have changed the API.
