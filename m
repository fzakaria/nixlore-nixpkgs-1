From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: drop, libgcrypt_1_8: drop
Date: Sun, 05 Jan 2025 23:17:53 +0000
Message-ID: <371269.c2571785382@nixpkgs.nixlore.dev>
In-Reply-To: <371269@nixpkgs.nixlore.dev>
References: <371269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371269#issuecomment-2571785382
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we ought to consider dropping `gnupg1orig`, too; it’s theoretically not EOL but it’s been 6½ years since any release and we do have the compatibility package.

Edit: Though it seems like the compatibility package is also basically unused outside of one Perl package and `debootstrap`, and it seems like the latter is using GnuPG 2 in Debian. So perhaps we could just get rid of it all.
