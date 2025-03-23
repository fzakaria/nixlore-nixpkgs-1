From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Sun, 23 Mar 2025 19:18:43 +0000
Message-ID: <392492.c2746376531@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2746376531
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is very bad and we should not be shipping this. We should probably drop the DDX and just use `modesetting`.
