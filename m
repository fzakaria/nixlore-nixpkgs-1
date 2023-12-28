From: "camilosampedro" <camilosampedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tdarr
Date: Thu, 28 Dec 2023 09:00:48 +0000
Message-ID: <273459.c1870958864@nixpkgs.nixlore.dev>
In-Reply-To: <273459@nixpkgs.nixlore.dev>
References: <273459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273459#issuecomment-1870958864
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused with the license of this package. There are inconsistencies:
- The homepage has a license that looks a bit restrictive: https://home.tdarr.io/eula
- The repository shows that the project uses an ISC license, with is much more permissive: https://en.wikipedia.org/wiki/ISC_license
- In the AUR, the configs say that it's a package under the GPL3 license: https://aur.archlinux.org/cgit/aur.git/tree/.SRCINFO?h=tdarr

Better to clarify this before adding it
