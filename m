From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Wed, 14 Aug 2024 16:16:03 +0000
Message-ID: <332385.c2289225068@nixpkgs.nixlore.dev>
In-Reply-To: <332385@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#issuecomment-2289225068
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also pick [`f9eb925` (#298783)](https://github.com/NixOS/nixpkgs/pull/298783/commits/f9eb9258cafd8359292be9c413a58590ee291dc7)
> 
> Also there are some additional changes in [`b476b96` (#298783)](https://github.com/NixOS/nixpkgs/pull/298783/commits/b476b9681d4d3ca3e29c3a8b83b3c22552bc8b40) and [`4a3db5a` (#298783)](https://github.com/NixOS/nixpkgs/pull/298783/commits/4a3db5a7999aff6fb1dfcd9c33a5cfb64dd8770e) which I think are worthwhile to carry over to here

I went and merged this since while those changes are nice to have, they're not essential, and `mupdf` is broken for a long time in `nixpkgs` so it is better to fix it and improve the package later.
