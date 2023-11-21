From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace broken udev paths with systemd
Date: Tue, 21 Nov 2023 13:37:48 +0000
Message-ID: <268718.c1820942865@nixpkgs.nixlore.dev>
In-Reply-To: <268718@nixpkgs.nixlore.dev>
References: <268718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268718#issuecomment-1820942865
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao to the best of my knowledge, yes; it aims to be independent of the init system while maintaining compatibility. Perhaps we should find/add some NixOS tests for this. At the very least, using `${pkgs.eudev}/bin/udevadm` resolves to a file that exists. :)

Still it feels strange that some udevadms are from systemd while others are from eudev, how about just use systemd, is the impact on closure size that big?
