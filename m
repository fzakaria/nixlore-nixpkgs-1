From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyparted: fix build after update to 3.13.0
Date: Tue, 07 Nov 2023 04:36:30 +0000
Message-ID: <264228.c1797810642@nixpkgs.nixlore.dev>
In-Reply-To: <264228@nixpkgs.nixlore.dev>
References: <264228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264228#issuecomment-1797810642
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `pytestCheckHook` instead of `make test`?
It's a lot of work to keep the makefile patches up to date, and `make test` seems less necessary to us.
