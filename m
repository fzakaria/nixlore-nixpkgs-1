From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: add bin and lib outputs
Date: Thu, 18 Jul 2024 19:18:27 +0000
Message-ID: <328008.c2237358972@nixpkgs.nixlore.dev>
In-Reply-To: <328008@nixpkgs.nixlore.dev>
References: <328008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328008#issuecomment-2237358972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the main problem elsewhere.  The default prefix.  And various risks from other packages assuming that everything is inside that (single) prefix.  For example, even now the `libgcrypt.pc` refers to this `$out`.
