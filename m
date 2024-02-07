From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Wed, 07 Feb 2024 19:41:52 +0000
Message-ID: <287043.c1932746424@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1932746424
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polygon `boot.initrd.systemd.enable = true;` will enable the systemd-based initrd, which *does* work with the `boot.initrd.network` options; in fact, initrd networking with systemd initrd has seemed significantly more reliable.
