From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Tue, 14 May 2024 05:53:57 +0000
Message-ID: <310617.c2109342005@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2109342005
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rocmPackages_5.mivisionx` fails due to failure of its dependency `python311Packages.torchWithRocm`, which [fails on master since update to 2.3.0 few days ago](https://hydra.nixos.org/build/259580033). Therefore I think this can be safely merged.
