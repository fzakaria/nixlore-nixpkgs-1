From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontsdir: fix cross
Date: Sun, 05 Jan 2025 17:56:27 +0000
Message-ID: <371049.c2571703976@nixpkgs.nixlore.dev>
In-Reply-To: <371049@nixpkgs.nixlore.dev>
References: <371049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371049#issuecomment-2571703976
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's strange, I'm just using the local and cross system config under the `nixpkgs` option in NixOS but I don't know how that could cause this.

Can you paste a minimal reproducer here?

callPackage is supposed to choose the package-set for us, so I wouldn't expect this extra fix to be needed.
