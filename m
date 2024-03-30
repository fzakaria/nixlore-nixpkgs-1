From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aggdraw: fix build for Python 3.12
Date: Sat, 30 Mar 2024 14:25:46 +0000
Message-ID: <298455.c2028087108@nixpkgs.nixlore.dev>
In-Reply-To: <298455@nixpkgs.nixlore.dev>
References: <298455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298455#issuecomment-2028087108
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why these fixes are applied as patches instead of updating the version to 1.3.18?

I also came through this issue while running nixpkgs-review for #299993 and it looks like updating to 1.3.18 fixes both of the issues addressed by the patches.
