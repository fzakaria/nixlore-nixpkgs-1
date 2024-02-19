From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Mon, 19 Feb 2024 12:10:37 +0000
Message-ID: <289814.c1952319790@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1952319790
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out, @7c6f434c, the hashes have changed as I moved from `sha256` to `hash`, the latter using SRI format (`nix hash to-sri`).

Going over the changes once again I notice that the hashes for `icu67` and `icu66` are the same, Yikes! Please allow me to ~~doubletriple~~quadruple check and correct this. Be right back!🫨
