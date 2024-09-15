From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] python311Packages.jupyterlab: 4.2.0 -> 4.2.5
Date: Sun, 15 Sep 2024 14:38:35 +0000
Message-ID: <342053.c2351621236@nixpkgs.nixlore.dev>
In-Reply-To: <342053@nixpkgs.nixlore.dev>
References: <342053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342053#issuecomment-2351621236
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest that we could just patch with https://github.com/jupyterlab/jupyterlab/commit/88e24baac551196f9cb3de16bd060a7ab1597674 to avoid the big diff https://github.com/jupyterlab/jupyterlab/compare/v4.2.0...v4.2.5

..but I'm guessing we don't actually build our own assets for this package anyway?
