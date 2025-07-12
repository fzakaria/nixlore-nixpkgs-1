From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Sat, 12 Jul 2025 17:50:04 +0000
Message-ID: <424422.c3065909972@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3065909972
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into this some more: are you sure this changes anything? I just noticed that there are no provisions in `meson.build` searching for nftables. After grepping through the code it looks like libvirt is searching for `nft` in `PATH` instead?
