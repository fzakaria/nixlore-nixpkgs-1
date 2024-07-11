From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Thu, 11 Jul 2024 04:56:21 +0000
Message-ID: <325996.c2222030729@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2222030729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing unsafe about it, at least in the sense that it's "normal" not to have ProtectSystem at all.  I think I'll suggest this option for default in NixOS systemd.services.knot.
