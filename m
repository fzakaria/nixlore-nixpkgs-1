From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] KDE Gear 24.08
Date: Sat, 24 Aug 2024 10:33:22 +0000
Message-ID: <336548.c2308334749@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548#issuecomment-2308334749
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for `audiotube` to correctly display album/song's cover image, `kdePackages.qtimageformats` needs to be added to buildInputs.
