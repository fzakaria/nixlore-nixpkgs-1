From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix cross compilation
Date: Sun, 22 Dec 2024 11:02:21 +0000
Message-ID: <367009.c2558416276@nixpkgs.nixlore.dev>
In-Reply-To: <367009@nixpkgs.nixlore.dev>
References: <367009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367009#issuecomment-2558416276
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's annoying that the macos build from ofborg fails because of the nixos test, I think we should probably include that test in passthru for linux only.
